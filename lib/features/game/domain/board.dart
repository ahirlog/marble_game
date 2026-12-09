import 'dart:collection';
import 'dart:math' as math;

import 'package:meta/meta.dart';

import '../../../core/constants/game_constants.dart';
import 'marble.dart';
import 'player.dart';
import 'position.dart';
import 'rotation.dart';

/// Immutable square board. Cells are stored row-major.
@immutable
final class Board {
  Board._(List<Marble?> cells, this.size)
    : _cells = List<Marble?>.unmodifiable(cells);

  factory Board.empty({int size = GameConstants.boardSize}) =>
      Board._(List<Marble?>.filled(size * size, null), size);

  factory Board.fromCells(List<Marble?> cells) {
    final size = math.sqrt(cells.length).round();
    if (size * size != cells.length) {
      throw ArgumentError.value(cells.length, 'cells', 'Board must be square');
    }
    return Board._(cells, size);
  }

  /// Builds a board from rows of text: `1` = player one, `2` = player two,
  /// anything else = empty. Marble ids are assigned in reading order.
  ///
  /// ```dart
  /// Board.fromAscii(['1...', '.2..', '....', '....']);
  /// ```
  factory Board.fromAscii(List<String> rows) {
    final size = rows.length;
    var nextId = 0;
    final cells = <Marble?>[];
    for (final row in rows) {
      if (row.length != size) {
        throw ArgumentError.value(row, 'rows', 'Every row needs $size cells');
      }
      for (final ch in row.split('')) {
        cells.add(switch (ch) {
          '1' => Marble(id: nextId++, owner: Player.one),
          '2' => Marble(id: nextId++, owner: Player.two),
          _ => null,
        });
      }
    }
    return Board._(cells, size);
  }

  factory Board.fromJson(Map<String, dynamic> json) {
    final raw = (json['cells'] as List<dynamic>).cast<Map<String, dynamic>?>();
    return Board.fromCells(<Marble?>[
      for (final cell in raw) cell == null ? null : Marble.fromJson(cell),
    ]);
  }

  final List<Marble?> _cells;
  final int size;

  UnmodifiableListView<Marble?> get cells => UnmodifiableListView(_cells);

  Marble? at(Position p) => _cells[p.toIndex(size: size)];

  bool isEmptyAt(Position p) => at(p) == null;

  bool get isFull => !_cells.contains(null);

  bool get isEmpty => _cells.every((c) => c == null);

  Iterable<Position> get positions sync* {
    for (var i = 0; i < _cells.length; i++) {
      yield Position.fromIndex(i, size: size);
    }
  }

  Iterable<Position> get emptyPositions =>
      positions.where((p) => _cells[p.toIndex(size: size)] == null);

  /// Every marble on the board together with its cell.
  Iterable<(Position, Marble)> get marbles sync* {
    for (var i = 0; i < _cells.length; i++) {
      final m = _cells[i];
      if (m != null) yield (Position.fromIndex(i, size: size), m);
    }
  }

  int countOf(Player player) => _cells.where((m) => m?.owner == player).length;

  /// Returns a new board with [marble] on [p].
  ///
  /// Throws [RangeError] when [p] is off the board and [StateError] when the
  /// cell is occupied.
  Board place(Position p, Marble marble) {
    if (!p.isInside(size)) throw RangeError('$p is outside the board');
    if (!isEmptyAt(p)) throw StateError('$p is already occupied');
    final next = List<Marble?>.of(_cells);
    next[p.toIndex(size: size)] = marble;
    return Board._(next, size);
  }

  /// Returns a new board with every ring shifted one cell counterclockwise.
  Board rotated() {
    final dest = RingRotation.ccwDestinations(size);
    final next = List<Marble?>.filled(_cells.length, null);
    for (var i = 0; i < _cells.length; i++) {
      next[dest[i]] = _cells[i];
    }
    return Board._(next, size);
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'cells': <Map<String, dynamic>?>[for (final m in _cells) m?.toJson()],
  };

  /// Text form, inverse of [Board.fromAscii] (ids are not preserved).
  List<String> toAscii() => <String>[
    for (var r = 0; r < size; r++)
      <String>[
        for (var c = 0; c < size; c++)
          switch (_cells[r * size + c]?.owner) {
            Player.one => '1',
            Player.two => '2',
            null => '.',
          },
      ].join(),
  ];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Board || other.size != size) return false;
    for (var i = 0; i < _cells.length; i++) {
      if (_cells[i] != other._cells[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(size, Object.hashAll(_cells));

  @override
  String toString() => 'Board(\n  ${toAscii().join('\n  ')}\n)';
}
