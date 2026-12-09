import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/marble_skins.dart';

/// Paints a glossy 3D-looking marble filling the canvas.
class MarblePainter extends CustomPainter {
  const MarblePainter({
    required this.palette,
    this.shadow = true,
    this.glow,
    this.glowStrength = 0,
  });

  final MarblePalette palette;
  final bool shadow;

  /// Optional halo colour (win highlight); drawn behind the marble.
  final Color? glow;
  final double glowStrength;

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.min(size.width, size.height) / 2;
    final c = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: c, radius: r);

    if (glow != null && glowStrength > 0) {
      canvas.drawCircle(
        c,
        r * (1.05 + 0.25 * glowStrength),
        Paint()
          ..color = glow!.withValues(alpha: 0.55 * glowStrength)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.35),
      );
    }

    if (shadow) {
      canvas.drawOval(
        Rect.fromCenter(
          center: c.translate(0, r * 0.22),
          width: r * 1.85,
          height: r * 1.6,
        ),
        Paint()
          ..color = const Color(0x66000000)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.22),
      );
    }

    // Body.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 1.05,
          colors: <Color>[palette.light, palette.base, palette.dark],
          stops: const <double>[0, 0.5, 1],
        ).createShader(rect),
    );

    // Bounce light from the board on the lower edge.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.2, 0.95),
          radius: 0.7,
          colors: <Color>[
            palette.light.withValues(alpha: 0.35),
            palette.light.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );

    // Rim.
    canvas.drawCircle(
      c,
      r - r * 0.03,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.06
        ..color = palette.dark.withValues(alpha: 0.45),
    );

    // Specular highlight.
    final spec = Rect.fromCenter(
      center: c.translate(-r * 0.32, -r * 0.42),
      width: r * 0.62,
      height: r * 0.38,
    );
    canvas
      ..save()
      ..translate(spec.center.dx, spec.center.dy)
      ..rotate(-0.5)
      ..translate(-spec.center.dx, -spec.center.dy)
      ..drawOval(
        spec,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              Colors.white.withValues(alpha: 0.85),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(spec),
      )
      ..restore();
    canvas.drawCircle(
      c.translate(-r * 0.38, -r * 0.46),
      r * 0.08,
      Paint()..color = Colors.white.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(MarblePainter old) =>
      old.palette != palette ||
      old.shadow != shadow ||
      old.glow != glow ||
      old.glowStrength != glowStrength;
}

/// A static marble, e.g. for avatars and legends.
class MarbleDot extends StatelessWidget {
  const MarbleDot({required this.palette, this.size = 24, super.key});

  final MarblePalette palette;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: MarblePainter(palette: palette)),
    ),
  );
}
