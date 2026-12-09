import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../game/data/saved_game_repository.dart';
import '../../game/domain/game_config.dart';
import '../../settings/application/settings_controller.dart';
import 'widgets/cpu_setup_sheet.dart';
import 'widgets/orbiting_marbles.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _playCpu(BuildContext context) async {
    final setup = await CpuSetupSheet.show(context);
    if (setup == null || !context.mounted) return;
    context.go(
      Routes.newGame(
        GameMode.vsCpu,
        difficulty: setup.difficulty,
        playFirst: setup.playFirst,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final hasSaved = ref.watch(savedGameControllerProvider);
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final reduce = ref.reduceMotion(context);

    final items = <Widget>[
      if (hasSaved)
        _MenuCard(
          icon: Icons.play_circle_fill_rounded,
          title: l10n.homeContinue,
          subtitle: l10n.homeContinueSubtitle,
          emphasized: true,
          onTap: () => context.go(Routes.resumeGame()),
        ),
      _MenuCard(
        icon: Icons.people_alt_rounded,
        title: l10n.homePlayFriend,
        subtitle: l10n.homePlayFriendSubtitle,
        emphasized: !hasSaved,
        onTap: () => context.go(Routes.newGame(GameMode.pvp)),
      ),
      _MenuCard(
        icon: Icons.smart_toy_rounded,
        title: l10n.homePlayCpu,
        subtitle: l10n.homePlayCpuSubtitle,
        onTap: () => _playCpu(context),
      ),
    ];

    Widget stagger(Widget child, int i) => reduce
        ? child
        : child
              .animate(delay: (120 + 70 * i).ms)
              .fadeIn(duration: 380.ms)
              .slideY(begin: 0.25, end: 0, curve: Curves.easeOutCubic);

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: <Widget>[
                    OrbitingMarbles(skin: skin, size: 180, animate: !reduce),
                    const SizedBox(height: 16),
                    Text(
                      l10n.appTitle,
                      style: context.text.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.homeTagline,
                      style: context.text.titleMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    for (var i = 0; i < items.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: stagger(items[i], i),
                      ),
                    const SizedBox(height: 12),
                    stagger(
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          _IconAction(
                            icon: Icons.menu_book_rounded,
                            label: l10n.homeHowToPlay,
                            onTap: () => context.go(Routes.howToPlay),
                          ),
                          _IconAction(
                            icon: Icons.insights_rounded,
                            label: l10n.homeStats,
                            onTap: () => context.go(Routes.stats),
                          ),
                          _IconAction(
                            icon: Icons.tune_rounded,
                            label: l10n.homeSettings,
                            onTap: () => context.go(Routes.settings),
                          ),
                        ],
                      ),
                      items.length,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.emphasized = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = emphasized ? colors.onPrimary : colors.onSurface;
    return Material(
      color: emphasized ? colors.primary : colors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      elevation: emphasized ? 6 : 0,
      shadowColor: colors.primary.withValues(alpha: 0.5),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: <Widget>[
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: fg.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: fg),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: context.text.titleLarge?.copyWith(color: fg),
                    ),
                    Text(
                      subtitle,
                      style: context.text.bodyMedium?.copyWith(
                        color: fg.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: fg.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: context.colors.primary),
              const SizedBox(height: 4),
              Text(
                label,
                style: context.text.labelLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
