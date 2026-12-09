// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.system,
  marbleSkin:
      $enumDecodeNullable(_$MarbleSkinEnumMap, json['marbleSkin']) ??
      MarbleSkin.ocean,
  turnSeconds:
      (json['turnSeconds'] as num?)?.toInt() ??
      GameConstants.defaultTurnSeconds,
  timeoutBehavior:
      $enumDecodeNullable(_$TimeoutBehaviorEnumMap, json['timeoutBehavior']) ??
      TimeoutBehavior.skipTurn,
  soundOn: json['soundOn'] as bool? ?? true,
  hapticsOn: json['hapticsOn'] as bool? ?? true,
  reduceMotion: json['reduceMotion'] as bool? ?? false,
  lastDifficulty:
      $enumDecodeNullable(_$AiDifficultyEnumMap, json['lastDifficulty']) ??
      AiDifficulty.medium,
  lastPlayFirst: json['lastPlayFirst'] as bool? ?? true,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'marbleSkin': _$MarbleSkinEnumMap[instance.marbleSkin]!,
      'turnSeconds': instance.turnSeconds,
      'timeoutBehavior': _$TimeoutBehaviorEnumMap[instance.timeoutBehavior]!,
      'soundOn': instance.soundOn,
      'hapticsOn': instance.hapticsOn,
      'reduceMotion': instance.reduceMotion,
      'lastDifficulty': _$AiDifficultyEnumMap[instance.lastDifficulty]!,
      'lastPlayFirst': instance.lastPlayFirst,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};

const _$MarbleSkinEnumMap = {
  MarbleSkin.ocean: 'ocean',
  MarbleSkin.classic: 'classic',
  MarbleSkin.neon: 'neon',
};

const _$TimeoutBehaviorEnumMap = {
  TimeoutBehavior.skipTurn: 'skipTurn',
  TimeoutBehavior.randomMove: 'randomMove',
};

const _$AiDifficultyEnumMap = {
  AiDifficulty.easy: 'easy',
  AiDifficulty.medium: 'medium',
  AiDifficulty.hard: 'hard',
};
