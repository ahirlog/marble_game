import 'dart:math' as math;

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/marble_skins.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../game/domain/game_config.dart';
import '../../game/domain/player.dart';
import '../../game/presentation/player_labels.dart';
import '../../game/presentation/widgets/marble_painter.dart';
import '../../settings/application/settings_controller.dart';
import '../application/stats_controller.dart';
import '../domain/game_stats.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final stats = ref.watch(statsControllerProvider);
    final reduce = ref.reduceMotion(context);

    final cards = <Widget>[
      _PvpCard(stats: stats.pvp),
      for (final d in AiDifficulty.values)
        _CpuCard(difficulty: d, stats: stats.cpuFor(d)),
    ];

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.statsTitle)),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: <Widget>[
                Center(
                  child: Text(
                    l10n.statsTotal(stats.totalGames),
                    style: context.text.titleMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                if (stats.totalGames == 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.sports_esports_rounded,
                          size: 72,
                          color: context.colors.primary.withValues(alpha: 0.6),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.statsNoGames,
                          style: context.text.titleMedium,
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                for (var i = 0; i < cards.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: reduce
                        ? cards[i]
                        : cards[i]
                              .animate(delay: (60 * i).ms)
                              .fadeIn(duration: 320.ms)
                              .slideY(begin: 0.15, end: 0),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PvpCard extends ConsumerWidget {
  const _PvpCard({required this.stats});

  final PvpStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final p1 = skin.paletteFor(Player.one);
    final p2 = skin.paletteFor(Player.two);
    final total = math.max(1, stats.games);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.people_alt_rounded, color: context.colors.primary),
                const SizedBox(width: 8),
                Text(l10n.statsVsFriend, style: context.text.titleLarge),
                const Spacer(),
                Text(
                  '${stats.games} ${l10n.statsGames.toLowerCase()}',
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                _Metric(
                  label: l10n.playerNumber(1),
                  value: stats.playerOneWins,
                  leading: MarbleDot(palette: p1, size: 16),
                ),
                _Metric(label: l10n.statsDraws, value: stats.draws),
                _Metric(
                  label: l10n.playerNumber(2),
                  value: stats.playerTwoWins,
                  leading: MarbleDot(palette: p2, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 12,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeOutCubic,
                  builder: (context, t, _) => Row(
                    children: <Widget>[
                      _Bar(flex: stats.playerOneWins * t, color: p1.base),
                      _Bar(
                        flex: stats.draws * t,
                        color: context.colors.outlineVariant,
                      ),
                      _Bar(flex: stats.playerTwoWins * t, color: p2.base),
                      _Bar(
                        flex: total * (1 - t) + (stats.games == 0 ? 1 : 0),
                        color: context.colors.surfaceContainerHighest,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.flex, required this.color});

  final double flex;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final f = (flex * 1000).round();
    if (f <= 0) return const SizedBox.shrink();
    return Expanded(
      flex: f,
      child: ColoredBox(color: color),
    );
  }
}

class _CpuCard extends StatelessWidget {
  const _CpuCard({required this.difficulty, required this.stats});

  final AiDifficulty difficulty;
  final CpuStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final game = context.gameColors;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.smart_toy_rounded, color: context.colors.primary),
                const SizedBox(width: 8),
                Text(
                  '${l10n.statsVsCpu} · ${context.difficultyName(difficulty)}',
                  style: context.text.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                _WinRateRing(rate: stats.winRate, color: game.success),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          _Metric(label: l10n.statsWins, value: stats.wins),
                          _Metric(label: l10n.statsLosses, value: stats.losses),
                          _Metric(label: l10n.statsDraws, value: stats.draws),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          _Metric(
                            label: l10n.statsStreak,
                            value: stats.currentStreak,
                            small: true,
                          ),
                          _Metric(
                            label: l10n.statsBestStreak,
                            value: stats.bestStreak,
                            small: true,
                          ),
                          Expanded(
                            child: Column(
                              children: <Widget>[
                                Text(
                                  stats.fastestWinTurns == null
                                      ? '–'
                                      : l10n.statsTurns(stats.fastestWinTurns!),
                                  style: context.text.titleSmall,
                                ),
                                Text(
                                  l10n.statsFastestWin,
                                  style: context.text.labelSmall?.copyWith(
                                    color: context.colors.onSurfaceVariant,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    this.leading,
    this.small = false,
  });

  final String label;
  final int value;
  final Widget? leading;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading!,
                const SizedBox(width: 6),
              ],
              TweenAnimationBuilder<int>(
                tween: IntTween(begin: 0, end: value),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => Text(
                  '$v',
                  style: small
                      ? context.text.titleSmall
                      : context.text.headlineSmall,
                ),
              ),
            ],
          ),
          Text(
            label,
            style: context.text.labelSmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _WinRateRing extends StatelessWidget {
  const _WinRateRing({required this.rate, required this.color});

  final double rate;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      label: '${l10n.statsWinRate} ${(rate * 100).round()}%',
      excludeSemantics: true,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: rate),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => SizedBox.square(
          dimension: 76,
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              CircularProgressIndicator(
                value: v,
                strokeWidth: 7,
                strokeCap: StrokeCap.round,
                color: color,
                backgroundColor: context.colors.surfaceContainerHighest,
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      '${(v * 100).round()}%',
                      style: context.text.titleMedium,
                    ),
                    Text(
                      l10n.statsWinRate,
                      style: context.text.labelSmall?.copyWith(fontSize: 9),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
