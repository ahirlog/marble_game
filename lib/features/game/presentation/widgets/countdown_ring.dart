import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/game_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/game_colors.dart';

/// Circular turn timer drawn around [child].
///
/// Driven locally by an [AnimationController] synced to [deadline], so the
/// game state never has to change every second.
class CountdownRing extends StatefulWidget {
  const CountdownRing({
    required this.total,
    required this.child,
    this.deadline,
    this.pausedRemaining,
    this.size = 56,
    this.strokeWidth = 4,
    this.showSeconds = false,
    super.key,
  });

  final Duration total;
  final DateTime? deadline;
  final Duration? pausedRemaining;
  final double size;
  final double strokeWidth;
  final bool showSeconds;
  final Widget child;

  @override
  State<CountdownRing> createState() => _CountdownRingState();
}

class _CountdownRingState extends State<CountdownRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, value: 1);
    _sync();
  }

  @override
  void didUpdateWidget(CountdownRing old) {
    super.didUpdateWidget(old);
    if (old.deadline != widget.deadline ||
        old.pausedRemaining != widget.pausedRemaining ||
        old.total != widget.total) {
      _sync();
    }
  }

  void _sync() {
    final total = widget.total.inMicroseconds;
    if (total <= 0) return;
    final paused = widget.pausedRemaining;
    final deadline = widget.deadline;
    if (paused != null) {
      _c
        ..stop()
        ..value = (paused.inMicroseconds / total).clamp(0, 1);
    } else if (deadline != null) {
      final remaining = deadline.difference(clock.now());
      _c.value = (remaining.inMicroseconds / total).clamp(0, 1);
      if (remaining > Duration.zero) {
        _c.animateTo(0, duration: remaining);
      }
    } else {
      _c
        ..stop()
        ..value = 1;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = context.gameColors;
    final track = context.colors.onSurface.withValues(alpha: 0.12);
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final v = _c.value;
        final secondsLeft = (v * widget.total.inMilliseconds / 1000).ceil();
        final warn =
            secondsLeft <= GameConstants.warningSeconds &&
            widget.deadline != null &&
            v > 0;
        // Pulse once per second during the warning window.
        final pulse = warn
            ? 1 +
                  0.06 *
                      math
                          .sin(v * widget.total.inMilliseconds / 1000 * math.pi)
                          .abs()
            : 1.0;
        return Transform.scale(
          scale: pulse,
          child: SizedBox.square(
            dimension: widget.size,
            child: CustomPaint(
              painter: _RingPainter(
                value: v,
                color: _colorFor(v, game),
                track: track,
                strokeWidth: widget.strokeWidth,
              ),
              child: Center(
                child: widget.showSeconds
                    ? Text(
                        '$secondsLeft',
                        style: context.text.titleMedium?.copyWith(
                          color: _colorFor(v, game),
                          fontFeatures: const <FontFeature>[
                            FontFeature.tabularFigures(),
                          ],
                        ),
                      )
                    : child,
              ),
            ),
          ),
        );
      },
      child: widget.child,
    );
  }

  static Color _colorFor(double v, GameColors g) {
    if (v > 0.5) return Color.lerp(g.warning, g.success, (v - 0.5) * 2)!;
    if (v > 0.2) return Color.lerp(g.danger, g.warning, (v - 0.2) / 0.3)!;
    return g.danger;
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.color,
    required this.track,
    required this.strokeWidth,
  });

  final double value;
  final Color color;
  final Color track;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = track,
    );
    if (value <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}
