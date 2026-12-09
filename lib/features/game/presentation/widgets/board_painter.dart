import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/game_colors.dart';
import '../../domain/position.dart';
import '../../domain/rotation.dart';
import 'board_geometry.dart';

/// Paints the board surface: wells, ring guides and direction arrows.
///
/// [rotation] (0..1) drives the "rings are turning" highlight: guides glow and
/// the arrow chevrons travel counterclockwise.
class BoardPainter extends CustomPainter {
  BoardPainter({
    required this.colors,
    required this.cells,
    required this.rotation,
  }) : super(repaint: rotation);

  final GameColors colors;
  final int cells;
  final Animation<double> rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final geo = BoardGeometry(size.width, cells: cells);
    final boardRect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      boardRect,
      Radius.circular(size.width * 0.07),
    );

    // Surface.
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[colors.boardTop, colors.boardBottom],
        ).createShader(boardRect),
    );
    // Top sheen.
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: <Color>[
            Colors.white.withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(boardRect),
    );
    canvas.drawRRect(
      rrect.deflate(1),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = colors.boardEdge,
    );

    final t = rotation.value;
    final pulse = math.sin(math.pi * t);
    _paintRings(canvas, geo, pulse, t);
    _paintWells(canvas, geo);
  }

  void _paintWells(Canvas canvas, BoardGeometry geo) {
    for (var r = 0; r < cells; r++) {
      for (var c = 0; c < cells; c++) {
        final center = geo.centerOf(Position(r, c));
        final rect = Rect.fromCircle(center: center, radius: geo.wellRadius);
        canvas
          ..drawCircle(
            center,
            geo.wellRadius,
            Paint()
              ..shader = RadialGradient(
                center: const Alignment(0, -0.6),
                radius: 1.1,
                colors: <Color>[colors.cellWellShade, colors.cellWell],
              ).createShader(rect),
          )
          // Lower lip catches light.
          ..drawArc(
            rect.deflate(1),
            0.25 * math.pi,
            0.5 * math.pi,
            false,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.5
              ..color = Colors.white.withValues(alpha: 0.10),
          );
      }
    }
  }

  void _paintRings(Canvas canvas, BoardGeometry geo, double pulse, double t) {
    for (var layer = 0; layer < RingRotation.ringCount(cells); layer++) {
      final ring = RingRotation.ccwRing(cells, layer);
      if (ring.length < 2) continue;
      final a = geo.centerOf(Position(layer, layer));
      final b = geo.centerOf(Position(cells - 1 - layer, cells - 1 - layer));
      final rect = Rect.fromPoints(a, b);
      final guide = RRect.fromRectAndRadius(
        rect,
        Radius.circular(geo.cellSize * 0.5),
      );
      final alpha = colors.ringGuide.a;
      canvas.drawRRect(
        guide,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = geo.cellSize * (0.05 + 0.05 * pulse)
          ..color = colors.ringGuide.withValues(
            alpha: (alpha + (1 - alpha) * 0.45 * pulse).clamp(0, 1),
          ),
      );

      // Chevrons in the middle of each side, pointing counterclockwise:
      // left side down, bottom right, right side up, top left.
      final shift = geo.cellSize * 0.35 * t;
      final mids = <(Offset, Offset)>[
        (Offset(rect.left, rect.center.dy), const Offset(0, 1)),
        (Offset(rect.center.dx, rect.bottom), const Offset(1, 0)),
        (Offset(rect.right, rect.center.dy), const Offset(0, -1)),
        (Offset(rect.center.dx, rect.top), const Offset(-1, 0)),
      ];
      for (final (mid, dir) in mids) {
        _chevron(
          canvas,
          mid + dir * shift,
          dir,
          geo.cellSize * (layer == 0 ? 0.13 : 0.10),
          colors.ringGuide.withValues(alpha: (0.55 + 0.45 * pulse).clamp(0, 1)),
        );
      }
    }
  }

  void _chevron(Canvas canvas, Offset at, Offset dir, double s, Color color) {
    final normal = Offset(-dir.dy, dir.dx);
    final tip = at + dir * s;
    final path = ui.Path()
      ..moveTo(
        (at - dir * s * 0.2 + normal * s).dx,
        (at - dir * s * 0.2 + normal * s).dy,
      )
      ..lineTo(tip.dx, tip.dy)
      ..lineTo(
        (at - dir * s * 0.2 - normal * s).dx,
        (at - dir * s * 0.2 - normal * s).dy,
      );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = s * 0.45
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(BoardPainter old) =>
      old.colors != colors || old.cells != cells || old.rotation != rotation;
}
