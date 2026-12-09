import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/game_engine.dart';
import 'package:marble_game/features/game/domain/game_outcome.dart';
import 'package:marble_game/features/game/domain/game_snapshot.dart';
import 'package:marble_game/features/game/domain/history_entry.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/position.dart';
import 'package:marble_game/features/game/domain/win_detector.dart';

GameSnapshot snap(List<String> rows, {Player toMove = Player.one}) =>
    GameSnapshot(
      board: Board.fromAscii(rows),
      currentPlayer: toMove,
      nextMarbleId: 100,
    );

void main() {
  group('WinDetector', () {
    test('4x4 has 10 lines', () {
      expect(WinDetector.allLines(4).length, 10);
    });

    final cases = <String, List<String>>{
      'row': <String>['....', '1111', '....', '....'],
      'column': <String>['..1.', '..1.', '..1.', '..1.'],
      'diagonal': <String>['1...', '.1..', '..1.', '...1'],
      'anti-diagonal': <String>['...1', '..1.', '.1..', '1...'],
    };
    cases.forEach((name, rows) {
      test('detects $name', () {
        final board = Board.fromAscii(rows);
        expect(WinDetector.linesFor(board, Player.one), hasLength(1));
        expect(WinDetector.linesFor(board, Player.two), isEmpty);
      });
    });
  });

  group('GameEngine.applyMove', () {
    test('places, rotates, passes the turn', () {
      final s = GameSnapshot.initial();
      final r = GameEngine.applyMove(s, const Position(0, 0));
      expect(r.afterPlace.at(const Position(0, 0))?.owner, Player.one);
      expect(r.afterRotate.at(const Position(1, 0))?.owner, Player.one);
      expect(r.outcome, const GameOutcome.ongoing());
      expect(r.next.currentPlayer, Player.two);
      expect(r.next.turn, 2);
      expect(r.next.nextMarbleId, 1);
    });

    test('mover wins when rotation completes their line', () {
      // After rotation the left column (0,0)->(1,0) etc. Player one fills
      // the top row except (0,0) and plays (0,0): after rotation the top row
      // shifts left and the column/row check must find a line.
      // Build a board that after rotation has player one on the whole left column.
      // Left column after rotation receives from: (0,0)->(1,0), (1,0)->(2,0),
      // (2,0)->(3,0), and (0,1)->(0,0).
      final s = snap(<String>['.1..', '1...', '1...', '....']);
      final r = GameEngine.applyMove(s, const Position(0, 0));
      expect(r.outcome, isA<OutcomeWin>());
      expect((r.outcome as OutcomeWin).winner, Player.one);
      expect(r.next.currentPlayer, Player.one);
    });

    test('opponent wins when rotation completes only their line', () {
      // Same shape for player two; player one moves elsewhere.
      final s = snap(<String>['22..', '2...', '2...', '....']);
      // Before move, player two has (0,0),(1,0),(2,0),(0,1): after rotation
      // left column = (0,1)->(0,0), (0,0)->(1,0), (1,0)->(2,0), (2,0)->(3,0).
      final r = GameEngine.applyMove(s, const Position(2, 2));
      expect(r.outcome, isA<OutcomeWin>());
      expect((r.outcome as OutcomeWin).winner, Player.two);
    });

    test('both aligned is a draw', () {
      // Player two gets left column after rotation, player one gets right
      // column: right column receives (3,3)->(2,3), (2,3)->(1,3),
      // (1,3)->(0,3), (3,2)->(3,3).
      final s = snap(<String>['22..', '2..1', '2..1', '..1.']);
      final r = GameEngine.applyMove(s, const Position(3, 3));
      expect(r.outcome, const GameOutcome.draw(reason: DrawReason.bothAligned));
    });

    test('full board without lines is a draw', () {
      // 15 marbles, one gap at (1,1). No line appears after rotation.
      final s = snap(<String>['1122', '2.11', '1122', '2121']);
      final r = GameEngine.applyMove(s, const Position(1, 1));
      expect(r.afterRotate.isFull, isTrue);
      expect(WinDetector.linesFor(r.afterRotate, Player.one), isEmpty);
      expect(WinDetector.linesFor(r.afterRotate, Player.two), isEmpty);
      expect(r.outcome, const GameOutcome.draw(reason: DrawReason.boardFull));
    });

    test('occupied cell throws', () {
      final s = snap(<String>['1...', '....', '....', '....']);
      expect(
        () => GameEngine.applyMove(s, const Position(0, 0)),
        throwsStateError,
      );
      expect(GameEngine.canPlace(s, const Position(0, 0)), isFalse);
    });
  });

  test('skipTurn flips player and keeps board', () {
    final s = GameSnapshot.initial();
    final next = GameEngine.skipTurn(s);
    expect(next.currentPlayer, Player.two);
    expect(next.board, s.board);
    expect(next.turn, 2);
  });

  test('models survive json round trip', () {
    final r = GameEngine.applyMove(
      snap(<String>['.1..', '1...', '1...', '....']),
      const Position(0, 0),
    );
    final outcomeJson =
        jsonDecode(jsonEncode(r.outcome.toJson())) as Map<String, dynamic>;
    expect(GameOutcome.fromJson(outcomeJson), r.outcome);

    final snapJson =
        jsonDecode(jsonEncode(r.next.toJson())) as Map<String, dynamic>;
    expect(GameSnapshot.fromJson(snapJson), r.next);

    const entry = HistoryEntry.placed(
      turn: 3,
      player: Player.two,
      position: Position(1, 2),
      auto: true,
    );
    final entryJson =
        jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>;
    expect(HistoryEntry.fromJson(entryJson), entry);
  });
}
