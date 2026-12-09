import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// One-shot confetti explosion from the centre of the area.
///
/// Particle motion is analytic (position = f(t)), so painting is cheap and
/// there is no per-frame simulation state.
class ConfettiBurst extends StatefulWidget {
  const ConfettiBurst({
    required this.colors,
    this.count = 140,
    this.duration = const Duration(milliseconds: 3200),
    this.seed,
    super.key,
  });

  final List<Color> colors;
  final int count;
  final Duration duration;
  final int? seed;

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..forward();
  late final List<_Particle> _particles = _spawn();

  List<_Particle> _spawn() {
    final rnd = math.Random(widget.seed);
    return List<_Particle>.generate(widget.count, (_) {
      final angle = -math.pi / 2 + (rnd.nextDouble() - 0.5) * math.pi * 0.95;
      final speed = 0.55 + rnd.nextDouble() * 0.85;
      return _Particle(
        vx: math.cos(angle) * speed * 0.8,
        vy: math.sin(angle) * speed,
        spin: (rnd.nextDouble() - 0.5) * 16,
        size: 5 + rnd.nextDouble() * 6,
        color: widget.colors[rnd.nextInt(widget.colors.length)],
        round: rnd.nextDouble() < 0.3,
        wobble: rnd.nextDouble() * math.pi * 2,
      );
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _ConfettiPainter(_particles, _c),
      ),
    ),
  );
}

class _Particle {
  const _Particle({
    required this.vx,
    required this.vy,
    required this.spin,
    required this.size,
    required this.color,
    required this.round,
    required this.wobble,
  });

  final double vx;
  final double vy;
  final double spin;
  final double size;
  final Color color;
  final bool round;
  final double wobble;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.particles, this.progress) : super(repaint: progress);

  final List<_Particle> particles;
  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value * 3.2; // seconds-ish
    if (progress.value >= 1) return;
    final origin = Offset(size.width / 2, size.height * 0.45);
    final scale = size.height;
    const gravity = 0.9;
    final drag = 1 - math.exp(-1.6 * t);
    final fade = progress.value < 0.7 ? 1.0 : (1 - progress.value) / 0.3;
    final paint = Paint();
    for (final p in particles) {
      final x =
          origin.dx +
          (p.vx / 1.6) * drag * scale +
          math.sin(t * 4 + p.wobble) * 6;
      final y =
          origin.dy +
          (p.vy / 1.6) * drag * scale +
          0.5 * gravity * t * t * scale * 0.35;
      paint.color = p.color.withValues(alpha: fade.clamp(0, 1));
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(p.spin * t);
      if (p.round) {
        canvas.drawCircle(Offset.zero, p.size * 0.4, paint);
      } else {
        // Flip effect: width oscillates like a tumbling paper strip.
        final w = p.size * (0.3 + 0.7 * math.cos(t * 6 + p.wobble).abs());
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: w, height: p.size * 0.5),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => false;
}
