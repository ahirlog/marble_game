import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/constants/game_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/marble_skins.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../game/domain/game_config.dart';
import '../../game/domain/player.dart';
import '../../game/presentation/widgets/marble_painter.dart';
import '../../stats/application/stats_controller.dart';
import '../application/settings_controller.dart';
import '../domain/app_settings.dart';

final packageInfoProvider = FutureProvider<PackageInfo>(
  (ref) => PackageInfo.fromPlatform(),
);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _resetStats(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.resetStatsTitle),
        content: Text(l10n.resetStatsBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.colors.error,
              foregroundColor: context.colors.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.reset),
          ),
        ],
      ),
    );
    if (!(ok ?? false)) return;
    await ref.read(statsControllerProvider.notifier).reset();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.statsResetDone)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final s = ref.watch(settingsControllerProvider);
    final c = ref.read(settingsControllerProvider.notifier);
    final version = ref.watch(packageInfoProvider).value?.version;

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.settingsTitle)),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: <Widget>[
                _Section(
                  title: l10n.settingsAppearance,
                  children: <Widget>[
                    _Labeled(
                      label: l10n.settingsTheme,
                      child: SegmentedButton<AppThemeMode>(
                        showSelectedIcon: false,
                        segments: <ButtonSegment<AppThemeMode>>[
                          ButtonSegment<AppThemeMode>(
                            value: AppThemeMode.system,
                            label: Text(l10n.themeSystem),
                            icon: const Icon(Icons.brightness_auto_rounded),
                          ),
                          ButtonSegment<AppThemeMode>(
                            value: AppThemeMode.light,
                            label: Text(l10n.themeLight),
                            icon: const Icon(Icons.light_mode_rounded),
                          ),
                          ButtonSegment<AppThemeMode>(
                            value: AppThemeMode.dark,
                            label: Text(l10n.themeDark),
                            icon: const Icon(Icons.dark_mode_rounded),
                          ),
                        ],
                        selected: <AppThemeMode>{s.themeMode},
                        onSelectionChanged: (v) => c.setThemeMode(v.first),
                      ),
                    ),
                    _Labeled(
                      label: l10n.settingsMarbles,
                      scrollable: false,
                      child: Row(
                        children: <Widget>[
                          for (final skin in MarbleSkin.values)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: _SkinOption(
                                  skin: skin,
                                  label: switch (skin) {
                                    MarbleSkin.ocean => l10n.skinOcean,
                                    MarbleSkin.classic => l10n.skinClassic,
                                    MarbleSkin.neon => l10n.skinNeon,
                                  },
                                  selected: s.marbleSkin == skin,
                                  onTap: () => c.setMarbleSkin(skin),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.settingsGameplay,
                  children: <Widget>[
                    _Labeled(
                      label: l10n.settingsTurnTimer,
                      child: SegmentedButton<int>(
                        showSelectedIcon: false,
                        segments: <ButtonSegment<int>>[
                          for (final sec in GameConstants.turnSecondOptions)
                            ButtonSegment<int>(
                              value: sec,
                              label: Text(
                                sec == 0
                                    ? l10n.timerOff
                                    : l10n.timerSeconds(sec),
                              ),
                            ),
                        ],
                        selected: <int>{s.turnSeconds},
                        onSelectionChanged: (v) => c.setTurnSeconds(v.first),
                      ),
                    ),
                    _Labeled(
                      label: l10n.settingsTimeout,
                      child: SegmentedButton<TimeoutBehavior>(
                        showSelectedIcon: false,
                        segments: <ButtonSegment<TimeoutBehavior>>[
                          ButtonSegment<TimeoutBehavior>(
                            value: TimeoutBehavior.skipTurn,
                            label: Text(l10n.timeoutSkip),
                            icon: const Icon(Icons.skip_next_rounded),
                          ),
                          ButtonSegment<TimeoutBehavior>(
                            value: TimeoutBehavior.randomMove,
                            label: Text(l10n.timeoutRandom),
                            icon: const Icon(Icons.casino_rounded),
                          ),
                        ],
                        selected: <TimeoutBehavior>{s.timeoutBehavior},
                        onSelectionChanged: s.turnSeconds == 0
                            ? null
                            : (v) => c.setTimeoutBehavior(v.first),
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.settingsFeedback,
                  children: <Widget>[
                    SwitchListTile(
                      secondary: const Icon(Icons.volume_up_rounded),
                      title: Text(l10n.settingsSound),
                      value: s.soundOn,
                      onChanged: (v) => c.setSound(on: v),
                    ),
                    SwitchListTile(
                      secondary: const Icon(Icons.vibration_rounded),
                      title: Text(l10n.settingsHaptics),
                      value: s.hapticsOn,
                      onChanged: (v) => c.setHaptics(on: v),
                    ),
                    SwitchListTile(
                      secondary: const Icon(Icons.motion_photos_off_rounded),
                      title: Text(l10n.settingsReduceMotion),
                      subtitle: Text(l10n.settingsReduceMotionHint),
                      value: s.reduceMotion,
                      onChanged: (v) => c.setReduceMotion(on: v),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.settingsData,
                  children: <Widget>[
                    ListTile(
                      leading: Icon(
                        Icons.delete_sweep_rounded,
                        color: context.colors.error,
                      ),
                      title: Text(
                        l10n.settingsResetStats,
                        style: TextStyle(color: context.colors.error),
                      ),
                      onTap: () => _resetStats(context, ref),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.settingsAbout,
                  children: <Widget>[
                    ListTile(
                      leading: const Icon(Icons.info_outline_rounded),
                      title: Text(l10n.appTitle),
                      subtitle: version == null
                          ? null
                          : Text(l10n.settingsVersion(version)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.description_outlined),
                      title: Text(l10n.settingsLicenses),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => showLicensePage(
                        context: context,
                        applicationName: l10n.appTitle,
                        applicationVersion: version,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Text(
              title.toUpperCase(),
              style: context.text.labelMedium?.copyWith(
                color: context.colors.primary,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(children: children),
            ),
          ),
        ],
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({
    required this.label,
    required this.child,
    this.scrollable = true,
  });

  final String label;
  final Widget child;

  /// Wide segmented controls scroll sideways on narrow phones.
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(label, style: context.text.titleSmall),
          const SizedBox(height: 8),
          if (scrollable)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: child,
            )
          else
            child,
        ],
      ),
    );
  }
}

class _SkinOption extends StatelessWidget {
  const _SkinOption({
    required this.skin,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final MarbleSkin skin;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: selected
                ? colors.primaryContainer
                : colors.surfaceContainerHighest.withValues(alpha: 0.4),
            border: Border.all(
              color: selected ? colors.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  MarbleDot(palette: skin.paletteFor(Player.one), size: 26),
                  const SizedBox(width: 6),
                  MarbleDot(palette: skin.paletteFor(Player.two), size: 26),
                ],
              ),
              const SizedBox(height: 8),
              Text(label, style: context.text.labelLarge),
            ],
          ),
        ),
      ),
    );
  }
}
