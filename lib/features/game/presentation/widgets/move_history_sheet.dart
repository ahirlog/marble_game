import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/marble_skins.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../settings/application/settings_controller.dart';
import '../../application/game_controller.dart';
import '../../application/game_state.dart';
import '../../domain/history_entry.dart';
import '../player_labels.dart';
import 'marble_painter.dart';

/// Bottom sheet listing every turn, newest first. Updates live.
class MoveHistorySheet extends ConsumerWidget {
  const MoveHistorySheet({required this.launch, super.key});

  final GameLaunch launch;

  static Future<void> show(BuildContext context, GameLaunch launch) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => MoveHistorySheet(launch: launch),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gameControllerProvider(launch);
    final history = ref.watch(provider.select((s) => s.history));
    final config = ref.watch(provider.select((s) => s.config));
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final l10n = context.l10n;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.55,
      maxChildSize: 0.9,
      builder: (context, scroll) => Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Row(
              children: <Widget>[
                Text(l10n.moves, style: context.text.titleLarge),
                const Spacer(),
                Text(
                  '${history.length}',
                  style: context.text.titleMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: history.isEmpty
                ? Center(
                    child: Text(
                      l10n.historyEmpty,
                      style: context.text.bodyLarge?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: scroll,
                    itemCount: history.length,
                    itemBuilder: (context, i) {
                      final entry = history[history.length - 1 - i];
                      final (player, turn, subtitle) = switch (entry) {
                        PlacedEntry(
                          :final player,
                          :final turn,
                          :final position,
                          :final auto,
                        ) =>
                          (
                            player,
                            turn,
                            auto
                                ? '${l10n.historyPlaced(position.label)} · ${l10n.historyAuto}'
                                : l10n.historyPlaced(position.label),
                          ),
                        SkippedEntry(:final player, :final turn) => (
                          player,
                          turn,
                          l10n.historySkipped,
                        ),
                      };
                      return ListTile(
                        leading: Opacity(
                          opacity: entry is SkippedEntry ? 0.4 : 1,
                          child: MarbleDot(
                            palette: skin.paletteFor(player),
                            size: 28,
                          ),
                        ),
                        title: Text(context.playerName(config, player)),
                        subtitle: Text(subtitle),
                        trailing: Text(
                          l10n.turnLabel(turn),
                          style: context.text.labelMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
