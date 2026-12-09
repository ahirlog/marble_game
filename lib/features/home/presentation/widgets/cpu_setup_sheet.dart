import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../game/domain/game_config.dart';
import '../../../game/presentation/player_labels.dart';
import '../../../settings/application/settings_controller.dart';

/// Choice made in [CpuSetupSheet].
typedef CpuSetup = ({AiDifficulty difficulty, bool playFirst});

/// Difficulty and turn order picker before a game against the CPU.
class CpuSetupSheet extends ConsumerStatefulWidget {
  const CpuSetupSheet({super.key});

  static Future<CpuSetup?> show(BuildContext context) =>
      showModalBottomSheet<CpuSetup>(
        context: context,
        isScrollControlled: true,
        builder: (_) => const CpuSetupSheet(),
      );

  @override
  ConsumerState<CpuSetupSheet> createState() => _CpuSetupSheetState();
}

class _CpuSetupSheetState extends ConsumerState<CpuSetupSheet> {
  late AiDifficulty _difficulty;
  late bool _playFirst;

  @override
  void initState() {
    super.initState();
    final s = ref.read(settingsControllerProvider);
    _difficulty = s.lastDifficulty;
    _playFirst = s.lastPlayFirst;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(l10n.cpuSheetTitle, style: context.text.headlineSmall),
            const SizedBox(height: 20),
            Text(l10n.cpuSheetDifficulty, style: context.text.titleSmall),
            const SizedBox(height: 8),
            for (final d in AiDifficulty.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _DifficultyTile(
                  difficulty: d,
                  selected: d == _difficulty,
                  onTap: () => setState(() => _difficulty = d),
                ),
              ),
            const SizedBox(height: 12),
            Text(l10n.cpuSheetOrder, style: context.text.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: <ButtonSegment<bool>>[
                ButtonSegment<bool>(
                  value: true,
                  label: Text(l10n.cpuSheetYouFirst),
                  icon: const Icon(Icons.person_rounded),
                ),
                ButtonSegment<bool>(
                  value: false,
                  label: Text(l10n.cpuSheetCpuFirst),
                  icon: const Icon(Icons.memory_rounded),
                ),
              ],
              selected: <bool>{_playFirst},
              onSelectionChanged: (v) => setState(() => _playFirst = v.first),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                ref
                    .read(settingsControllerProvider.notifier)
                    .rememberCpuChoice(_difficulty, playFirst: _playFirst);
                Navigator.of(context).pop<CpuSetup>((
                  difficulty: _difficulty,
                  playFirst: _playFirst,
                ));
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.startGame),
            ),
          ],
        ),
      ),
    );
  }
}

class _DifficultyTile extends StatelessWidget {
  const _DifficultyTile({
    required this.difficulty,
    required this.selected,
    required this.onTap,
  });

  final AiDifficulty difficulty;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dots = difficulty.index + 1;
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected
              ? colors.primaryContainer
              : colors.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? colors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: <Widget>[
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Icon(
                      Icons.circle,
                      size: 10,
                      color: i < dots
                          ? colors.primary
                          : colors.onSurface.withValues(alpha: 0.2),
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        context.difficultyName(difficulty),
                        style: context.text.titleMedium,
                      ),
                      Text(
                        context.difficultyHint(difficulty),
                        style: context.text.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedScale(
                  scale: selected ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutBack,
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
