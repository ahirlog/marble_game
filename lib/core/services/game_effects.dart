import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/application/settings_controller.dart';
import 'audio_service.dart';
import 'haptics_service.dart';

/// Feedback moments in the game. Each maps to a sound and/or a haptic.
enum GameEffect { place, rotate, win, lose, draw, tick, invalid, undo, tap }

abstract interface class GameEffects {
  void emit(GameEffect effect);
}

final gameEffectsProvider = Provider<GameEffects>(SettingsAwareEffects.new);

/// Plays sound and haptics for an effect, honouring the user's settings.
final class SettingsAwareEffects implements GameEffects {
  SettingsAwareEffects(this._ref);

  final Ref _ref;

  @override
  void emit(GameEffect effect) {
    final settings = _ref.read(settingsControllerProvider);
    if (settings.soundOn) {
      final sfx = _sound(effect);
      if (sfx != null) _ref.read(soundPlayerProvider).play(sfx);
    }
    if (settings.hapticsOn) {
      final haptic = _haptic(effect);
      if (haptic != null) _ref.read(hapticsProvider).play(haptic);
    }
  }

  static Sfx? _sound(GameEffect e) => switch (e) {
    GameEffect.place => Sfx.place,
    GameEffect.rotate => Sfx.rotate,
    GameEffect.win => Sfx.win,
    GameEffect.lose => Sfx.lose,
    GameEffect.draw => Sfx.draw,
    GameEffect.tick => Sfx.tick,
    GameEffect.invalid => Sfx.invalid,
    GameEffect.undo || GameEffect.tap => Sfx.tap,
  };

  static HapticKind? _haptic(GameEffect e) => switch (e) {
    GameEffect.place => HapticKind.light,
    GameEffect.rotate => null,
    GameEffect.win => HapticKind.heavy,
    GameEffect.lose || GameEffect.draw => HapticKind.medium,
    GameEffect.tick ||
    GameEffect.tap ||
    GameEffect.undo => HapticKind.selection,
    GameEffect.invalid => HapticKind.error,
  };
}
