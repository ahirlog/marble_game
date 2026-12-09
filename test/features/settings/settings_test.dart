import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/core/services/key_value_store.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/settings/application/settings_controller.dart';
import 'package:marble_game/features/settings/domain/app_settings.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('SettingsController', () {
    test('defaults when nothing stored', () {
      final c = ProviderContainer.test(
        overrides: [
          keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore()),
        ],
      );
      expect(c.read(settingsControllerProvider), const AppSettings());
    });

    test('changes persist and reload', () async {
      final store = MemoryKeyValueStore();
      final c = ProviderContainer.test(
        overrides: [keyValueStoreProvider.overrideWithValue(store)],
      );
      c.read(settingsControllerProvider.notifier)
        ..setTurnSeconds(0)
        ..setMarbleSkin(MarbleSkin.neon)
        ..rememberCpuChoice(AiDifficulty.hard, playFirst: false);
      await Future<void>.delayed(Duration.zero);

      final c2 = ProviderContainer.test(
        overrides: [keyValueStoreProvider.overrideWithValue(store)],
      );
      final s = c2.read(settingsControllerProvider);
      expect(s.turnSeconds, 0);
      expect(s.marbleSkin, MarbleSkin.neon);
      final config = s.configFor(GameMode.vsCpu);
      expect(config.difficulty, AiDifficulty.hard);
      expect(config.humanPlayer, Player.two);
      expect(config.hasTimer, isFalse);
    });

    test('corrupt data falls back to defaults', () {
      final store = MemoryKeyValueStore(<String, String>{
        'settings.v1': '{oops',
      });
      final c = ProviderContainer.test(
        overrides: [keyValueStoreProvider.overrideWithValue(store)],
      );
      expect(c.read(settingsControllerProvider), const AppSettings());
    });
  });

  testWidgets('settings screen toggles persist', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpMarbleApp(tester, location: '/settings', store: store);
    expect(find.text('Sound effects'), findsOneWidget);

    await tester.tap(find.text('Sound effects'));
    await tester.pump(const Duration(milliseconds: 300));

    final saved =
        jsonDecode(store.values['settings.v1']!) as Map<String, dynamic>;
    expect(saved['soundOn'], isFalse);
  });
}
