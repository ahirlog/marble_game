import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Full-screen backdrop: vertical gradient plus a soft glow behind content.
class GradientBackground extends StatelessWidget {
  const GradientBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final g = context.gameColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[g.backgroundTop, g.backgroundBottom],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.35),
            radius: 0.9,
            colors: <Color>[
              context.colors.primary.withValues(alpha: 0.14),
              Colors.transparent,
            ],
          ),
        ),
        child: child,
      ),
    );
  }
}
