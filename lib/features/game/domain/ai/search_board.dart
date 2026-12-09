import '../board.dart';
import '../player.dart';
import '../rotation.dart';
import '../win_detector.dart';

/// Result of a move from the mover's point of view.
enum SearchResult { ongoing, moverWins, opponentWins, draw }

/// Compact, allocation-light board used by the AI search.
///
/// Cells hold `0` (empty), `1` (player one) or `2` (player two). The rules
/// mirror [Board] + `GameEngine` exactly; tests cross-check both.
abstract final class SearchBoard {
  static int code(Player p) => p == Player.one ? 1 : 2;

  static int other(int player) => 3 - player;

  static List<int> fromBoard(Board board) => <int>[
    for (final m in board.cells) m == null ? 0 : code(m.owner),
  ];

  static List<int> destinations(int size) => RingRotation.ccwDestinations(size);

  static final Map<int, List<List<int>>> _lines = <int, List<List<int>>>{};

  static List<List<int>> lines(int size) => _lines.putIfAbsent(
    size,
    () => <List<int>>[
      for (final line in WinDetector.allLines(size))
        <int>[for (final p in line) p.toIndex(size: size)],
    ],
  );

  static List<int> empties(List<int> cells) => <int>[
    for (var i = 0; i < cells.length; i++)
      if (cells[i] == 0) i,
  ];

  /// Places [player] on [index] and rotates. Returns a new list.
  static List<int> play(List<int> cells, int index, int player, int size) {
    final dest = destinations(size);
    final next = List<int>.filled(cells.length, 0);
    for (var i = 0; i < cells.length; i++) {
      final v = i == index ? player : cells[i];
      if (v != 0) next[dest[i]] = v;
    }
    return next;
  }

  static bool hasLine(List<int> cells, int player, int size) {
    for (final line in lines(size)) {
      var all = true;
      for (final i in line) {
        if (cells[i] != player) {
          all = false;
          break;
        }
      }
      if (all) return true;
    }
    return false;
  }

  static SearchResult evaluate(List<int> cells, int mover, int size) {
    final mine = hasLine(cells, mover, size);
    final theirs = hasLine(cells, other(mover), size);
    if (mine && theirs) return SearchResult.draw;
    if (mine) return SearchResult.moverWins;
    if (theirs) return SearchResult.opponentWins;
    if (!cells.contains(0)) return SearchResult.draw;
    return SearchResult.ongoing;
  }

  /// Static score of [cells] for [player]: open lines weighted by how many
  /// marbles they already hold, minus the same for the opponent.
  ///
  /// The score also looks at the board one rotation ahead, because every
  /// future move rotates the rings before lines are checked.
  static int heuristic(List<int> cells, int player, int size) {
    const weights = <int>[0, 1, 6, 30, 200];
    final rotated = List<int>.filled(cells.length, 0);
    final dest = destinations(size);
    for (var i = 0; i < cells.length; i++) {
      if (cells[i] != 0) rotated[dest[i]] = cells[i];
    }
    var score = 0;
    final opp = other(player);
    for (final board in <List<int>>[cells, rotated]) {
      for (final line in lines(size)) {
        var mine = 0;
        var theirs = 0;
        for (final i in line) {
          final v = board[i];
          if (v == player) {
            mine++;
          } else if (v == opp) {
            theirs++;
          }
        }
        if (theirs == 0) score += weights[mine];
        if (mine == 0) score -= weights[theirs];
      }
    }
    return score;
  }
}
