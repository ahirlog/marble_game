import 'dart:ui' show Size;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/app.dart';
import 'package:marble_game/core/router/app_router.dart';
import 'package:marble_game/core/services/key_value_store.dart';
import 'package:marble_game/features/game/application/game_timings.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'fakes.dart';

/// Pumps the whole app with test doubles and returns its container.
Future<ProviderContainer> pumpMarbleApp(
  WidgetTester tester, {
  String location = '/',
  KeyValueStore? store,
  RecordingEffects? effects,
  GameTimings timings = GameTimings.instant,
  List<Override> extra = const <Override>[],
}) async {
  PackageInfo.setMockInitialValues(
    appName: 'Marble Game',
    packageName: 'in.ahirlog.marble_game',
    version: '2.0.0',
    buildNumber: '2',
    buildSignature: '',
  );
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  // A controlled ProviderScope disposes its container (and any game timers)
  // together with the widget tree.
  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        ...testOverrides(store: store, effects: effects, timings: timings),
        ...extra,
      ],
      child: const MarbleApp(),
    ),
  );
  final container = ProviderScope.containerOf(
    tester.element(find.byType(MarbleApp)),
  );
  container.read(routerProvider).go(location);
  // Let the page transition and staggered entrances finish.
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  return container;
}
