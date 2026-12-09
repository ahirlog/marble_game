import 'package:animations/animations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/game/presentation/game_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/stats/presentation/stats_screen.dart';
import '../../features/tutorial/presentation/how_to_play_screen.dart';
import 'routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: Routes.home,
        pageBuilder: (context, state) =>
            _page(state, const HomeScreen(), SharedAxisTransitionType.scaled),
        routes: <RouteBase>[
          GoRoute(
            path: Routes.game.substring(1),
            pageBuilder: (context, state) => _page(
              state,
              GameScreen(
                args: GameRouteArgs.fromQuery(state.uri.queryParameters),
              ),
              SharedAxisTransitionType.scaled,
            ),
          ),
          GoRoute(
            path: Routes.settings.substring(1),
            pageBuilder: (context, state) => _page(
              state,
              const SettingsScreen(),
              SharedAxisTransitionType.horizontal,
            ),
          ),
          GoRoute(
            path: Routes.stats.substring(1),
            pageBuilder: (context, state) => _page(
              state,
              const StatsScreen(),
              SharedAxisTransitionType.horizontal,
            ),
          ),
          GoRoute(
            path: Routes.howToPlay.substring(1),
            pageBuilder: (context, state) => _page(
              state,
              const HowToPlayScreen(),
              SharedAxisTransitionType.horizontal,
            ),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

Page<void> _page(
  GoRouterState state,
  Widget child,
  SharedAxisTransitionType type,
) => CustomTransitionPage<void>(
  key: state.pageKey,
  child: child,
  transitionDuration: const Duration(milliseconds: 420),
  reverseTransitionDuration: const Duration(milliseconds: 360),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return FadeTransition(opacity: animation, child: child);
    }
    return SharedAxisTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      transitionType: type,
      fillColor: Colors.transparent,
      child: child,
    );
  },
);
