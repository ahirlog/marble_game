import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/domain/game_config.dart';
import '../data/settings_repository.dart';
import '../domain/app_settings.dart';

final settingsControllerProvider =
    NotifierProvider<SettingsController, AppSettings>(SettingsController.new);

class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.read(settingsRepositoryProvider).load();

  void _update(AppSettings Function(AppSettings s) change) {
    state = change(state);
    unawaited(ref.read(settingsRepositoryProvider).save(state));
  }

  void setThemeMode(AppThemeMode mode) =>
      _update((s) => s.copyWith(themeMode: mode));

  void setMarbleSkin(MarbleSkin skin) =>
      _update((s) => s.copyWith(marbleSkin: skin));

  void setTurnSeconds(int? seconds) =>
      _update((s) => s.copyWith(turnSeconds: seconds));

  void setTimeoutBehavior(TimeoutBehavior behavior) =>
      _update((s) => s.copyWith(timeoutBehavior: behavior));

  void setSound({required bool on}) => _update((s) => s.copyWith(soundOn: on));

  void setHaptics({required bool on}) =>
      _update((s) => s.copyWith(hapticsOn: on));

  void setReduceMotion({required bool on}) =>
      _update((s) => s.copyWith(reduceMotion: on));

  void rememberCpuChoice(AiDifficulty difficulty, {required bool playFirst}) =>
      _update(
        (s) => s.copyWith(lastDifficulty: difficulty, lastPlayFirst: playFirst),
      );
}
