// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameConfig _$GameConfigFromJson(Map<String, dynamic> json) => _GameConfig(
  mode: $enumDecodeNullable(_$GameModeEnumMap, json['mode']) ?? GameMode.pvp,
  difficulty:
      $enumDecodeNullable(_$AiDifficultyEnumMap, json['difficulty']) ??
      AiDifficulty.medium,
  humanPlayer:
      $enumDecodeNullable(_$PlayerEnumMap, json['humanPlayer']) ?? Player.one,
  turnSeconds:
      (json['turnSeconds'] as num?)?.toInt() ??
      GameConstants.defaultTurnSeconds,
  timeoutBehavior:
      $enumDecodeNullable(_$TimeoutBehaviorEnumMap, json['timeoutBehavior']) ??
      TimeoutBehavior.skipTurn,
);

Map<String, dynamic> _$GameConfigToJson(_GameConfig instance) =>
    <String, dynamic>{
      'mode': _$GameModeEnumMap[instance.mode]!,
      'difficulty': _$AiDifficultyEnumMap[instance.difficulty]!,
      'humanPlayer': _$PlayerEnumMap[instance.humanPlayer]!,
      'turnSeconds': instance.turnSeconds,
      'timeoutBehavior': _$TimeoutBehaviorEnumMap[instance.timeoutBehavior]!,
    };

const _$GameModeEnumMap = {GameMode.pvp: 'pvp', GameMode.vsCpu: 'vsCpu'};

const _$AiDifficultyEnumMap = {
  AiDifficulty.easy: 'easy',
  AiDifficulty.medium: 'medium',
  AiDifficulty.hard: 'hard',
};

const _$PlayerEnumMap = {Player.one: 'one', Player.two: 'two'};

const _$TimeoutBehaviorEnumMap = {
  TimeoutBehavior.skipTurn: 'skipTurn',
  TimeoutBehavior.randomMove: 'randomMove',
};
