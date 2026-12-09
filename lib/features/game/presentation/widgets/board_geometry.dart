import 'package:material_ui/material_ui.dart';

import '../../domain/position.dart';

/// Pixel layout of a square board of [extent] logical pixels.
@immutable
class BoardGeometry {
  const BoardGeometry(this.extent, {this.cells = 4});

  final double extent;
  final int cells;

  double get padding => extent * 0.055;

  double get cellSize => (extent - padding * 2) / cells;

  double get marbleSize => cellSize * 0.78;

  double get wellRadius => cellSize * 0.41;

  Offset topLeftOf(Position p) =>
      Offset(padding + p.col * cellSize, padding + p.row * cellSize);

  Offset centerOf(Position p) =>
      topLeftOf(p) + Offset(cellSize / 2, cellSize / 2);

  Rect cellRect(Position p) => topLeftOf(p) & Size.square(cellSize);
}
