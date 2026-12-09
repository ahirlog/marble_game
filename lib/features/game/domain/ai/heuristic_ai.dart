import 'dart:math';

import '../game_snapshot.dart';
import '../position.dart';
import 'ai_strategy.dart';
import 'search_board.dart';

/// Medium: looks two plies ahead.
///
/// 1. Takes an immediate win.
/// 2. Avoids moves whose rotation hands the opponent a line.
/// 3. Prefers moves that leave the opponent no winning reply.
/// 4. Otherwise plays the best static position, with some randomness.
final class HeuristicAi implements AiStrategy {
  HeuristicAi({Random? random, this.blunderRate = 0.12})
    : _random = random ?? Random();

  final Random _random;

  /// Chance of playing any "safe" move instead of the best one.
  final double blunderRate;

  @override
  Position choose(GameSnapshot snapshot) {
    final size = snapshot.board.size;
    final cells = SearchBoard.fromBoard(snapshot.board);
    final me = SearchBoard.code(snapshot.currentPlayer);
    final opp = SearchBoard.other(me);
    final moves = SearchBoard.empties(cells);
    if (moves.isEmpty) throw StateError('No legal moves');

    final scored = <(int, int)>[];
    final safe = <int>[];
    for (final move in moves) {
      final next = SearchBoard.play(cells, move, me, size);
      final result = SearchBoard.evaluate(next, me, size);
      switch (result) {
        case SearchResult.moverWins:
          return Position.fromIndex(move, size: size);
        case SearchResult.opponentWins:
          scored.add((move, -100000));
          continue;
        case SearchResult.draw:
          scored.add((move, -500));
          continue;
        case SearchResult.ongoing:
          break;
      }

      var threats = 0;
      for (final reply in SearchBoard.empties(next)) {
        final after = SearchBoard.play(next, reply, opp, size);
        if (SearchBoard.evaluate(after, opp, size) == SearchResult.moverWins) {
          threats++;
        }
      }
      if (threats == 0) safe.add(move);
      final score =
          -threats * 2000 +
          SearchBoard.heuristic(next, me, size) +
          _random.nextInt(4);
      scored.add((move, score));
    }

    if (safe.isNotEmpty && _random.nextDouble() < blunderRate) {
      return Position.fromIndex(safe[_random.nextInt(safe.length)], size: size);
    }
    scored.sort((a, b) => b.$2.compareTo(a.$2));
    return Position.fromIndex(scored.first.$1, size: size);
  }
}
