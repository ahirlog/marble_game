import 'dart:math';

import '../game_snapshot.dart';
import '../position.dart';
import 'ai_strategy.dart';
import 'search_board.dart';

enum _Bound { exact, lower, upper }

typedef _Entry = ({int depth, int score, _Bound bound});

/// Hard: negamax with alpha-beta pruning, move ordering and a
/// transposition table. Depth grows as the board fills up.
final class MinimaxAi implements AiStrategy {
  MinimaxAi({Random? random, this.maxDepth}) : _random = random ?? Random();

  final Random _random;

  /// Fixed search depth; when null the depth adapts to the free cells.
  final int? maxDepth;

  static const int _win = 1000000;

  final Map<int, _Entry> _table = <int, _Entry>{};
  late int _size;

  /// Nodes visited by the last [choose] call (for tests and tuning).
  int nodes = 0;

  @override
  Position choose(GameSnapshot snapshot) {
    _size = snapshot.board.size;
    _table.clear();
    nodes = 0;
    final cells = SearchBoard.fromBoard(snapshot.board);
    final me = SearchBoard.code(snapshot.currentPlayer);
    final moves = SearchBoard.empties(cells);
    if (moves.isEmpty) throw StateError('No legal moves');

    final depth = maxDepth ?? _depthFor(moves.length);
    var alpha = -_win * 2;
    const beta = _win * 2;
    var bestScore = -_win * 2;
    final best = <int>[];

    for (final move in _ordered(cells, moves, me)) {
      final score = _scoreMove(cells, move, me, depth, -beta, -alpha, 0);
      if (score > bestScore) {
        bestScore = score;
        best
          ..clear()
          ..add(move);
      } else if (score == bestScore) {
        best.add(move);
      }
      if (score > alpha) alpha = score;
    }
    // Ties are broken randomly so games vary.
    return Position.fromIndex(best[_random.nextInt(best.length)], size: _size);
  }

  int _depthFor(int empties) {
    if (empties >= 13) return 4;
    if (empties >= 10) return 5;
    if (empties >= 7) return 6;
    return empties; // Endgame: search to the end.
  }

  /// Score of playing [move] for [player], from [player]'s point of view.
  int _scoreMove(
    List<int> cells,
    int move,
    int player,
    int depth,
    int alpha,
    int beta,
    int ply,
  ) {
    nodes++;
    final next = SearchBoard.play(cells, move, player, _size);
    switch (SearchBoard.evaluate(next, player, _size)) {
      case SearchResult.moverWins:
        return _win - ply; // Prefer faster wins.
      case SearchResult.opponentWins:
        return -_win + ply;
      case SearchResult.draw:
        return 0;
      case SearchResult.ongoing:
        if (depth <= 1) return SearchBoard.heuristic(next, player, _size);
        // The opponent's best reply, negated. Note the window swap: alpha and
        // beta here are already in the opponent's frame.
        return -_negamax(
          next,
          SearchBoard.other(player),
          depth - 1,
          alpha,
          beta,
          ply + 1,
        );
    }
  }

  /// Best score for [player] to move on [cells].
  int _negamax(
    List<int> cells,
    int player,
    int depth,
    int alpha,
    int beta,
    int ply,
  ) {
    final key = _key(cells, player);
    final alphaOrig = alpha;
    final cached = _table[key];
    if (cached != null && cached.depth >= depth) {
      switch (cached.bound) {
        case _Bound.exact:
          return cached.score;
        case _Bound.lower:
          alpha = max(alpha, cached.score);
        case _Bound.upper:
          beta = min(beta, cached.score);
      }
      if (alpha >= beta) return cached.score;
    }

    final moves = SearchBoard.empties(cells);
    var best = -_win * 2;
    for (final move in _ordered(cells, moves, player)) {
      final score = _scoreMove(cells, move, player, depth, -beta, -alpha, ply);
      if (score > best) best = score;
      if (score > alpha) alpha = score;
      if (alpha >= beta) break;
    }

    final bound = best <= alphaOrig
        ? _Bound.upper
        : best >= beta
        ? _Bound.lower
        : _Bound.exact;
    _table[key] = (depth: depth, score: best, bound: bound);
    return best;
  }

  /// Moves sorted by a cheap one-ply look: winning moves first, losing last.
  List<int> _ordered(List<int> cells, List<int> moves, int player) {
    final scored = <(int, int)>[
      for (final m in moves) (m, _quick(cells, m, player)),
    ]..sort((a, b) => b.$2.compareTo(a.$2));
    return <int>[for (final s in scored) s.$1];
  }

  int _quick(List<int> cells, int move, int player) {
    final next = SearchBoard.play(cells, move, player, _size);
    return switch (SearchBoard.evaluate(next, player, _size)) {
      SearchResult.moverWins => _win,
      SearchResult.opponentWins => -_win,
      SearchResult.draw => 0,
      SearchResult.ongoing => SearchBoard.heuristic(next, player, _size),
    };
  }

  /// Base-3 encoding of the cells plus the side to move.
  int _key(List<int> cells, int player) {
    var key = 0;
    for (final c in cells) {
      key = key * 3 + c;
    }
    return key * 2 + (player - 1);
  }
}
