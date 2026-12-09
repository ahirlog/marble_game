import 'package:meta/meta.dart';

import '../../../core/constants/game_constants.dart';

/// A cell coordinate on the board. Row 0 is the top, column 0 is the left.
@immutable
final class Position {
  const Position(this.row, this.col);

  factory Position.fromIndex(int index, {int size = GameConstants.boardSize}) =>
      Position(index ~/ size, index % size);

  factory Position.fromJson(Map<String, dynamic> json) =>
      Position(json['r'] as int, json['c'] as int);

  final int row;
  final int col;

  int toIndex({int size = GameConstants.boardSize}) => row * size + col;

  bool isInside(int size) => row >= 0 && row < size && col >= 0 && col < size;

  /// Chess-like label, e.g. `A1` for the top-left cell.
  String get label => '${String.fromCharCode(65 + col)}${row + 1}';

  Map<String, dynamic> toJson() => <String, dynamic>{'r': row, 'c': col};

  @override
  bool operator ==(Object other) =>
      other is Position && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'Position($row, $col)';
}
