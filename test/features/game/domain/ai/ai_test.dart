import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/features/game/domain/ai/ai_strategy.dart';
import 'package:marble_game/features/game/domain/ai/heuristic_ai.dart';
import 'package:marble_game/features/game/domain/ai/minimax_ai.dart';
import 'package:marble_game/features/game/domain/ai/random_ai.dart';
import 'package:marble_game/features/game/domain/ai/search_board.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/game_engine.dart';
import 'package:marble_game/features/game/domain/game_outcome.dart';
import 'package:marble_game/features/game/domain/game_snapshot.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/position.dart';

GameSnapshot snap(List<String> rows, Player toMove) => GameSnapshot(
  board: Board.fromAscii(rows),
  currentPlayer: toMove,
  nextMarbleId: 50,
);

/// Plays a full game between two strategies; returns the outcome.
GameOutcome playOut(AiStrategy one, AiStrategy two) {
  var s = GameSnapshot.initial();
  while (true) {
    final ai = s.currentPlayer == Player.one ? one : two;
    final r = GameEngine.applyMove(s, ai.choose(s));
    if (r.outcome.isOver) return r.outcome;
    s = r.next;
  }
}

void main() {
  // Player one wins by playing (0,0): left column fills after rotation.
  const winning = <String>['.1..', '1...', '1...', '.2.2'];
  // Player two threatens the same shape; player one must not let it happen.
  const mustBlock = <String>['.2..', '2...', '2...', '1..1'];

  group('SearchBoard mirrors GameEngine', () {
    test('random playouts agree', () {
      final rng = Random(3);
      for (var game = 0; game < 50; game++) {
        var s = GameSnapshot.initial();
        var cells = SearchBoard.fromBoard(s.board);
        while (true) {
          final empties = s.board.emptyPositions.toList();
          final p = empties[rng.nextInt(empties.length)];
          final r = GameEngine.applyMove(s, p);
          final mover = SearchBoard.code(s.currentPlayer);
          cells = SearchBoard.play(cells, p.toIndex(), mover, 4);
          expect(cells, SearchBoard.fromBoard(r.afterRotate));
          final expected = switch (r.outcome) {
            OutcomeOngoing() => SearchResult.ongoing,
            OutcomeDraw() => SearchResult.draw,
            OutcomeWin(:final winner) =>
              winner == s.currentPlayer
                  ? SearchResult.moverWins
                  : SearchResult.opponentWins,
          };
          expect(SearchBoard.evaluate(cells, mover, 4), expected);
          if (r.outcome.isOver) break;
          s = r.next;
        }
      }
    });
  });

  group('RandomAi', () {
    test('always returns an empty cell', () {
      final ai = RandomAi(random: Random(1));
      final s = snap(<String>['1212', '2121', '12.2', '2121'], Player.one);
      for (var i = 0; i < 10; i++) {
        expect(ai.choose(s), const Position(2, 2));
      }
    });
  });

  group('HeuristicAi', () {
    test('takes an immediate win', () {
      final ai = HeuristicAi(random: Random(1), blunderRate: 0);
      expect(ai.choose(snap(winning, Player.one)), const Position(0, 0));
    });

    test('avoids handing the opponent a win', () {
      final ai = HeuristicAi(random: Random(2), blunderRate: 0);
      final s = snap(mustBlock, Player.one);
      final move = ai.choose(s);
      final r = GameEngine.applyMove(s, move);
      expect(r.outcome, isNot(isA<OutcomeWin>()));
      // Opponent must not have a winning reply either.
      for (final reply in r.next.board.emptyPositions) {
        final r2 = GameEngine.applyMove(r.next, reply);
        final o = r2.outcome;
        if (o is OutcomeWin) expect(o.winner, isNot(Player.two));
      }
    });
  });

  group('MinimaxAi', () {
    test('takes an immediate win', () {
      final ai = MinimaxAi(random: Random(1));
      expect(ai.choose(snap(winning, Player.one)), const Position(0, 0));
    });

    test('search on empty board is fast enough', () {
      final ai = MinimaxAi(random: Random(1));
      final sw = Stopwatch()..start();
      ai.choose(GameSnapshot.initial());
      expect(sw.elapsedMilliseconds, lessThan(3000));
    });

    test('hard beats easy in most games', () {
      var hardWins = 0;
      var hardLosses = 0;
      for (var i = 0; i < 20; i++) {
        final hard = MinimaxAi(random: Random(i));
        final easy = RandomAi(random: Random(100 + i));
        final hardFirst = i.isEven;
        final outcome = hardFirst ? playOut(hard, easy) : playOut(easy, hard);
        if (outcome case OutcomeWin(:final winner)) {
          final hardPlayer = hardFirst ? Player.one : Player.two;
          winner == hardPlayer ? hardWins++ : hardLosses++;
        }
      }
      expect(hardWins, greaterThanOrEqualTo(16));
      expect(hardLosses, lessThanOrEqualTo(1));
    });
  });

  test('computeAiMove returns a legal move for every difficulty', () {
    final s = snap(<String>['12..', '....', '..21', '....'], Player.one);
    for (final d in AiDifficulty.values) {
      final p = computeAiMove((difficulty: d, snapshot: s, seed: 4));
      expect(s.board.isEmptyAt(p), isTrue);
    }
  });
}
