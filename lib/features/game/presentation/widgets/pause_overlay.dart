import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/context_extensions.dart';

/// Frosted overlay shown while the game is paused. Blurs the board so the
/// pause cannot be used as free thinking time.
class PauseOverlay extends StatelessWidget {
  const PauseOverlay({
    required this.onResume,
    required this.onRestart,
    required this.onQuit,
    super.key,
  });

  final VoidCallback onResume;
  final VoidCallback onRestart;
  final VoidCallback onQuit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: ColoredBox(
          color: context.colors.surface.withValues(alpha: 0.55),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Icon(
                        Icons.pause_circle_rounded,
                        size: 64,
                        color: context.colors.primary,
                      ),
                      const SizedBox(height: 8),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          l10n.paused,
                          style: context.text.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        autofocus: true,
                        onPressed: onResume,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(l10n.resume),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: onRestart,
                        icon: const Icon(Icons.replay_rounded),
                        label: Text(l10n.restart),
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: onQuit,
                        icon: const Icon(Icons.home_rounded),
                        label: Text(l10n.quitToHome),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
