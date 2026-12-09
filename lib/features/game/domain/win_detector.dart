import '../../../core/constants/game_constants.dart';
import 'board.dart';
import 'player.dart';
import 'position.dart';

/// A straight run of cells that wins when one player owns all of them.
typedef WinLine = List<Position>;

abstract final class WinDetector {
  static final Map<(int, int), List<WinLine>> _lines =
      <(int, int), List<WinLine>>{};

  /// All straight lines of [length] cells (rows, columns, both diagonals).
  static List<WinLine> allLines(
    int size, {
    int length = GameConstants.winLength,
  }) => _lines.putIfAbsent((size, length), () => _build(size, length));

  /// Lines on [board] fully owned by [player].
  static List<WinLine> linesFor(
    Board board,
    Player player, {
    int length = GameConstants.winLength,
  }) => <WinLine>[
    for (final line in allLines(board.size, length: length))
      if (line.every((p) => board.at(p)?.owner == player)) line,
  ];

  static List<WinLine> _build(int size, int length) {
    const directions = <(int, int)>[(0, 1), (1, 0), (1, 1), (1, -1)];
    final lines = <WinLine>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        for (final (dr, dc) in directions) {
          final line = <Position>[
            for (var i = 0; i < length; i++) Position(r + dr * i, c + dc * i),
          ];
          if (line.every((p) => p.isInside(size))) {
            lines.add(List<Position>.unmodifiable(line));
          }
        }
      }
    }
    return List<WinLine>.unmodifiable(lines);
  }
}
