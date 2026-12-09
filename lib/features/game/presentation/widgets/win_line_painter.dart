import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../domain/position.dart';
import 'board_geometry.dart';

/// Draws glowing strokes through winning lines, growing with [progress].
class WinLinePainter extends CustomPainter {
  WinLinePainter({
    required this.lines,
    required this.color,
    required this.progress,
    required this.cells,
  }) : super(repaint: progress);

  final List<List<Position>> lines;
  final Color color;
  final Animation<double> progress;
  final int cells;

  @override
  void paint(Canvas canvas, Size size) {
    final geo = BoardGeometry(size.width, cells: cells);
    final t = progress.value;
    if (t <= 0) return;
    for (final line in lines) {
      final start = geo.centerOf(line.first);
      final end = geo.centerOf(line.last);
      // Extend slightly past the end marbles.
      final dir = (end - start) / (end - start).distance;
      final a = start - dir * geo.cellSize * 0.32;
      final b = end + dir * geo.cellSize * 0.32;
      final path = ui.Path()
        ..moveTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy);
      final metric = path.computeMetrics().first;
      final partial = metric.extractPath(0, metric.length * t);
      final width = geo.cellSize * 0.16;
      canvas
        ..drawPath(
          partial,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = width * 2.2
            ..color = color.withValues(alpha: 0.45)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, width),
        )
        ..drawPath(
          partial,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = width
            ..color = color.withValues(alpha: 0.9),
        )
        ..drawPath(
          partial,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = width * 0.35
            ..color = Colors.white.withValues(alpha: 0.85),
        );
    }
  }

  @override
  bool shouldRepaint(WinLinePainter old) =>
      old.lines != lines || old.color != color || old.progress != progress;
}
