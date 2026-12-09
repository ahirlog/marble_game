import 'position.dart';

/// Ring rotation rules.
///
/// The board is split into concentric rings (a 4x4 board has an outer ring of
/// 12 cells and an inner ring of 4). After every placement each marble moves
/// one cell counterclockwise along its own ring.
abstract final class RingRotation {
  static final Map<int, List<int>> _destinations = <int, List<int>>{};

  /// For every cell index, the index the marble on it moves to.
  static List<int> ccwDestinations(int size) =>
      _destinations.putIfAbsent(size, () => _build(size));

  /// Number of concentric rings that rotate (a centre cell on odd boards
  /// stays put and is not counted).
  static int ringCount(int size) => size ~/ 2;

  /// Perimeter cells of ring [layer] in counterclockwise order, starting at
  /// the ring's top-left corner and heading down the left side.
  ///
  /// Each cell's marble moves to the next cell in this list.
  static List<Position> ccwRing(int size, int layer) {
    final lo = layer;
    final hi = size - 1 - layer;
    if (lo > hi) return const <Position>[];
    if (lo == hi) return <Position>[Position(lo, lo)];
    return <Position>[
      for (var r = lo; r < hi; r++) Position(r, lo), // left side, going down
      for (var c = lo; c < hi; c++) Position(hi, c), // bottom, going right
      for (var r = hi; r > lo; r--) Position(r, hi), // right side, going up
      for (var c = hi; c > lo; c--) Position(lo, c), // top, going left
    ];
  }

  static List<int> _build(int size) {
    final dest = List<int>.generate(size * size, (i) => i);
    for (var layer = 0; layer < ringCount(size); layer++) {
      final ring = ccwRing(size, layer);
      for (var i = 0; i < ring.length; i++) {
        final from = ring[i].toIndex(size: size);
        final to = ring[(i + 1) % ring.length].toIndex(size: size);
        dest[from] = to;
      }
    }
    return List<int>.unmodifiable(dest);
  }
}
