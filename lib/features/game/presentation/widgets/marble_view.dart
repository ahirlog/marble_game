import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/marble_skins.dart';
import 'marble_painter.dart';

/// One animated marble.
///
/// - [animateEntry]: drops in and squashes on impact when first mounted.
/// - [highlight]: pulses with a glow (part of the winning line).
/// - [dimmed]: fades back (not part of the winning line).
/// - [lastMove]: thin halo marking the most recently placed marble.
/// - [shakeTrigger]: shakes whenever the value changes (rejected tap).
class MarbleView extends StatefulWidget {
  const MarbleView({
    required this.palette,
    required this.size,
    this.animateEntry = false,
    this.dropDuration = const Duration(milliseconds: 260),
    this.highlight = false,
    this.glowColor,
    this.dimmed = false,
    this.lastMove = false,
    this.shakeTrigger = 0,
    this.reduceMotion = false,
    super.key,
  });

  final MarblePalette palette;
  final double size;
  final bool animateEntry;
  final Duration dropDuration;
  final bool highlight;
  final Color? glowColor;
  final bool dimmed;
  final bool lastMove;
  final int shakeTrigger;
  final bool reduceMotion;

  @override
  State<MarbleView> createState() => _MarbleViewState();
}

class _MarbleViewState extends State<MarbleView> with TickerProviderStateMixin {
  static const _squash = Duration(milliseconds: 360);

  late final AnimationController _entry;
  late final AnimationController _pulse;
  late final AnimationController _shake;
  late double _dropShare;

  @override
  void initState() {
    super.initState();
    final drop = widget.reduceMotion ? Duration.zero : widget.dropDuration;
    final total = drop + (widget.reduceMotion ? Duration.zero : _squash);
    _dropShare = total == Duration.zero
        ? 0
        : drop.inMicroseconds / total.inMicroseconds;
    _entry = AnimationController(
      vsync: this,
      duration: total == Duration.zero
          ? const Duration(milliseconds: 1)
          : total,
      value: widget.animateEntry && !widget.reduceMotion ? 0 : 1,
    );
    if (_entry.value < 1) _entry.forward();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
      value: 1,
    );
    _syncPulse();
  }

  @override
  void didUpdateWidget(MarbleView old) {
    super.didUpdateWidget(old);
    if (old.highlight != widget.highlight ||
        old.reduceMotion != widget.reduceMotion) {
      _syncPulse();
    }
    if (old.shakeTrigger != widget.shakeTrigger && !widget.reduceMotion) {
      _shake.forward(from: 0);
    }
  }

  void _syncPulse() {
    if (widget.highlight && !widget.reduceMotion) {
      _pulse.repeat(reverse: true);
    } else {
      _pulse
        ..stop()
        ..value = widget.highlight ? 1 : 0;
    }
  }

  @override
  void dispose() {
    _entry.dispose();
    _pulse.dispose();
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: widget.dimmed ? 0.32 : 1,
      duration: const Duration(milliseconds: 400),
      child: AnimatedBuilder(
        animation: Listenable.merge(<Listenable>[_entry, _pulse, _shake]),
        builder: (context, _) {
          final (sx, sy, opacity) = _entryTransform(_entry.value);
          final pulse = Curves.easeInOut.transform(_pulse.value);
          final scale = 1 + (widget.highlight ? 0.07 * pulse : 0);
          final shakeX = _shake.isAnimating
              ? math.sin(_shake.value * math.pi * 6) *
                    (1 - _shake.value) *
                    widget.size *
                    0.12
              : 0.0;
          return Transform.translate(
            offset: Offset(shakeX, 0),
            child: Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.diagonal3Values(sx * scale, sy * scale, 1),
              child: Opacity(
                opacity: opacity,
                child: SizedBox.square(
                  dimension: widget.size,
                  child: CustomPaint(
                    painter: MarblePainter(
                      palette: widget.palette,
                      glow: widget.highlight ? widget.glowColor : null,
                      glowStrength: widget.highlight ? 0.6 + 0.4 * pulse : 0,
                    ),
                    foregroundPainter: widget.lastMove
                        ? _HaloPainter(widget.palette.light)
                        : null,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Drop (scale down from above, fade in) then elastic squash on impact.
  (double, double, double) _entryTransform(double v) {
    if (v >= 1) return (1, 1, 1);
    if (_dropShare > 0 && v < _dropShare) {
      final k = Curves.easeInCubic.transform(v / _dropShare);
      final s = 1.55 - 0.55 * k;
      return (s, s, (k * 2.5).clamp(0, 1).toDouble());
    }
    final u = _dropShare >= 1 ? 1.0 : (v - _dropShare) / (1 - _dropShare);
    final e = Curves.elasticOut.transform(u.clamp(0, 1));
    return (1.12 - 0.12 * e, 0.86 + 0.14 * e, 1);
  }
}

class _HaloPainter extends CustomPainter {
  const _HaloPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    canvas.drawCircle(
      size.center(Offset.zero),
      r * 1.12,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.08
        ..color = color.withValues(alpha: 0.75),
    );
  }

  @override
  bool shouldRepaint(_HaloPainter old) => old.color != color;
}
