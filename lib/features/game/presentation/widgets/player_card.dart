import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/marble_skins.dart';
import 'countdown_ring.dart';
import 'marble_painter.dart';

/// One side's card: marble avatar, name, marbles on board, and the turn timer
/// around the avatar while it is this player's turn.
class PlayerCard extends StatelessWidget {
  const PlayerCard({
    required this.name,
    required this.palette,
    required this.active,
    required this.marbleCount,
    this.thinking = false,
    this.winner = false,
    this.turnLength,
    this.deadline,
    this.pausedRemaining,
    this.alignEnd = false,
    super.key,
  });

  final String name;
  final MarblePalette palette;
  final bool active;
  final int marbleCount;
  final bool thinking;
  final bool winner;
  final Duration? turnLength;
  final DateTime? deadline;
  final Duration? pausedRemaining;

  /// Mirror the layout for the right-hand card.
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final highlighted = active || winner;
    final avatar = SizedBox.square(
      dimension: 52,
      child: active && turnLength != null
          ? CountdownRing(
              total: turnLength!,
              deadline: deadline,
              pausedRemaining: pausedRemaining,
              size: 52,
              child: MarbleDot(palette: palette, size: 34),
            )
          : Center(child: MarbleDot(palette: palette, size: 34)),
    );

    final info = Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          name,
          style: context.text.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: thinking
              ? const _ThinkingDots(key: ValueKey<String>('thinking'))
              : Row(
                  key: const ValueKey<String>('count'),
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    MarbleDot(palette: palette, size: 10),
                    const SizedBox(width: 4),
                    Text(
                      '× $marbleCount',
                      style: context.text.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );

    return AnimatedScale(
      scale: highlighted ? 1 : 0.94,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: highlighted ? 1 : 0.6,
        duration: const Duration(milliseconds: 280),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
          padding: const EdgeInsets.fromLTRB(8, 8, 14, 8),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHigh.withValues(
              alpha: highlighted ? 0.95 : 0.6,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: highlighted
                  ? (winner ? context.gameColors.winGlow : palette.base)
                  : Colors.transparent,
              width: 2,
            ),
            boxShadow: highlighted
                ? <BoxShadow>[
                    BoxShadow(
                      color:
                          (winner ? context.gameColors.winGlow : palette.base)
                              .withValues(alpha: 0.35),
                      blurRadius: 18,
                      spreadRadius: -2,
                    ),
                  ]
                : const <BoxShadow>[],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: alignEnd ? TextDirection.rtl : TextDirection.ltr,
            children: <Widget>[
              avatar,
              const SizedBox(width: 10),
              Flexible(child: info),
            ],
          ),
        ),
      ),
    );
  }
}

/// Three dots bouncing in sequence while the CPU searches.
class _ThinkingDots extends StatefulWidget {
  const _ThinkingDots({super.key});

  @override
  State<_ThinkingDots> createState() => _ThinkingDotsState();
}

class _ThinkingDotsState extends State<_ThinkingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onSurfaceVariant;
    return SizedBox(
      height: 14,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (var i = 0; i < 3; i++)
              Transform.translate(
                offset: Offset(0, -4 * _bounce(_c.value - i * 0.15)),
                child: Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 0..1..0 hump during the first half of the cycle, rest otherwise.
  static double _bounce(double t) {
    final x = t % 1;
    return x < 0.5 ? math.sin(x * 2 * math.pi).clamp(0, 1).toDouble() : 0;
  }
}
