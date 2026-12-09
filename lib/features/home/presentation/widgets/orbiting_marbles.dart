import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/marble_skins.dart';
import '../../../game/domain/player.dart';
import '../../../game/presentation/widgets/marble_painter.dart';
import '../../../settings/domain/app_settings.dart';

/// Hero animation for the home screen: marbles travelling counterclockwise on
/// two rounded-square rings, echoing the game's rotation rule.
class OrbitingMarbles extends StatefulWidget {
  const OrbitingMarbles({
    required this.skin,
    this.size = 200,
    this.animate = true,
    super.key,
  });

  final MarbleSkin skin;
  final double size;
  final bool animate;

  @override
  State<OrbitingMarbles> createState() => _OrbitingMarblesState();
}

class _OrbitingMarblesState extends State<OrbitingMarbles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) _c.repeat();
  }

  @override
  void didUpdateWidget(OrbitingMarbles old) {
    super.didUpdateWidget(old);
    if (widget.animate && !_c.isAnimating) _c.repeat();
    if (!widget.animate) _c.stop();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p1 = widget.skin.paletteFor(Player.one);
    final p2 = widget.skin.paletteFor(Player.two);
    final outerColors = <MarblePalette>[p1, p2, p1, p2, p2, p1];
    final innerColors = <MarblePalette>[p2, p1];
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: widget.size,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final s = widget.size;
            final children = <Widget>[];
            void ring(
              double half,
              List<MarblePalette> palettes,
              double speed,
              double marble,
            ) {
              for (var i = 0; i < palettes.length; i++) {
                // Counterclockwise on screen = decreasing angle with y down.
                final t = (i / palettes.length - _c.value * speed) % 1;
                final pos = _squarePoint(t, half);
                children.add(
                  Positioned(
                    left: s / 2 + pos.dx - marble / 2,
                    top: s / 2 + pos.dy - marble / 2,
                    child: MarbleDot(palette: palettes[i], size: marble),
                  ),
                );
              }
            }

            ring(s * 0.40, outerColors, 1, s * 0.15);
            ring(s * 0.17, innerColors, 2, s * 0.12);
            return Stack(
              children: <Widget>[
                Positioned.fill(
                  child: CustomPaint(
                    painter: _GuidePainter(
                      color: Theme.of(context).colorScheme.onSurface
                          .withValues(alpha: 0.12),
                    ),
                  ),
                ),
                ...children,
              ],
            );
          },
        ),
      ),
    );
  }

  /// Point on a rounded square of half-size [half], parameter [t] in 0..1,
  /// travelling counterclockwise starting at the top-left heading down.
  static Offset _squarePoint(double t, double half) {
    // Use a superellipse for a soft rounded-square path.
    final angle = math.pi * 0.75 + t * math.pi * 2;
    final c = math.cos(angle);
    final s = math.sin(angle);
    const n = 4.0;
    final r =
        half / math.pow(math.pow(c.abs(), n) + math.pow(s.abs(), n), 1 / n);
    return Offset(c * r, s * r);
  }
}

class _GuidePainter extends CustomPainter {
  const _GuidePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = color;
    final c = size.center(Offset.zero);
    for (final half in <double>[size.width * 0.40, size.width * 0.17]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: c, width: half * 2, height: half * 2),
          Radius.circular(half * 0.45),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GuidePainter old) => old.color != color;
}
