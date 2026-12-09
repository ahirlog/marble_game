import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/marble_skins.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../settings/domain/app_settings.dart';
import '../../domain/game_config.dart';
import '../../domain/game_outcome.dart';
import '../player_labels.dart';
import 'marble_painter.dart';

enum ResultAction { rematch, home }

/// End-of-game sheet with the outcome and the next actions.
class ResultSheet extends StatelessWidget {
  const ResultSheet({
    required this.outcome,
    required this.config,
    required this.skin,
    required this.turns,
    this.reduceMotion = false,
    super.key,
  });

  final GameOutcome outcome;
  final GameConfig config;
  final MarbleSkin skin;
  final int turns;
  final bool reduceMotion;

  static Future<ResultAction?> show(
    BuildContext context, {
    required GameOutcome outcome,
    required GameConfig config,
    required MarbleSkin skin,
    required int turns,
    bool reduceMotion = false,
  }) => showModalBottomSheet<ResultAction>(
    context: context,
    isScrollControlled: true,
    builder: (_) => ResultSheet(
      outcome: outcome,
      config: config,
      skin: skin,
      turns: turns,
      reduceMotion: reduceMotion,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final game = context.gameColors;

    final (title, subtitle, Widget badge) = switch (outcome) {
      OutcomeWin(:final winner) => (
        !config.isVsCpu
            ? l10n.winsTitle(context.playerName(config, winner))
            : config.isCpu(winner)
            ? l10n.cpuWins
            : l10n.youWin,
        l10n.winSubtitle(turns),
        Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Icon(
              config.isCpu(winner)
                  ? Icons.sentiment_dissatisfied_rounded
                  : Icons.emoji_events_rounded,
              size: 88,
              color: config.isCpu(winner)
                  ? context.colors.onSurfaceVariant
                  : game.winGlow,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: MarbleDot(palette: skin.paletteFor(winner), size: 30),
            ),
          ],
        ),
      ),
      OutcomeDraw(:final reason) => (
        l10n.drawTitle,
        reason == DrawReason.bothAligned
            ? l10n.drawBothAligned
            : l10n.drawBoardFull,
        Icon(Icons.handshake_rounded, size: 88, color: context.colors.primary),
      ),
      OutcomeOngoing() => ('', '', const SizedBox.shrink()),
    };

    final animatedBadge = reduceMotion
        ? badge
        : badge
              .animate()
              .scale(
                begin: const Offset(0.3, 0.3),
                duration: 600.ms,
                curve: Curves.elasticOut,
              )
              .rotate(
                begin: -0.08,
                duration: 600.ms,
                curve: Curves.easeOutBack,
              );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            animatedBadge,
            const SizedBox(height: 12),
            Semantics(
              liveRegion: true,
              child: Text(
                title,
                style: context.text.headlineMedium,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: context.text.bodyLarge?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.of(context).pop(ResultAction.home),
                    icon: const Icon(Icons.home_rounded),
                    label: Text(l10n.home),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        Navigator.of(context).pop(ResultAction.rematch),
                    icon: const Icon(Icons.replay_rounded),
                    label: Text(l10n.rematch),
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
