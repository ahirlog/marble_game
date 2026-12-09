import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/constants/game_constants.dart';
import '../../game/domain/game_config.dart';
import '../../game/domain/player.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppThemeMode { system, light, dark }

/// Colour sets for the two players' marbles.
enum MarbleSkin { ocean, classic, neon }

@freezed
abstract class AppSettings with _$AppSettings {
  const AppSettings._();

  const factory AppSettings({
    @Default(AppThemeMode.system) AppThemeMode themeMode,
    @Default(MarbleSkin.ocean) MarbleSkin marbleSkin,

    /// `0` = no timer.
    @Default(GameConstants.defaultTurnSeconds) int turnSeconds,
    @Default(TimeoutBehavior.skipTurn) TimeoutBehavior timeoutBehavior,
    @Default(true) bool soundOn,
    @Default(true) bool hapticsOn,
    @Default(false) bool reduceMotion,

    /// Remembered choices from the "Play vs CPU" sheet.
    @Default(AiDifficulty.medium) AiDifficulty lastDifficulty,
    @Default(true) bool lastPlayFirst,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);

  /// Match configuration using these settings.
  GameConfig configFor(
    GameMode mode, {
    AiDifficulty? difficulty,
    bool? playFirst,
  }) => GameConfig(
    mode: mode,
    difficulty: difficulty ?? lastDifficulty,
    humanPlayer: (playFirst ?? lastPlayFirst) ? Player.one : Player.two,
    turnSeconds: turnSeconds,
    timeoutBehavior: timeoutBehavior,
  );
}
