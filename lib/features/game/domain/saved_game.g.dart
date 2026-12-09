// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_game.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedGame _$SavedGameFromJson(Map<String, dynamic> json) => _SavedGame(
  config: GameConfig.fromJson(json['config'] as Map<String, dynamic>),
  snapshot: GameSnapshot.fromJson(json['snapshot'] as Map<String, dynamic>),
  history:
      (json['history'] as List<dynamic>?)
          ?.map((e) => HistoryEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <HistoryEntry>[],
  undoStack:
      (json['undoStack'] as List<dynamic>?)
          ?.map((e) => GameSnapshot.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GameSnapshot>[],
);

Map<String, dynamic> _$SavedGameToJson(_SavedGame instance) =>
    <String, dynamic>{
      'config': instance.config.toJson(),
      'snapshot': instance.snapshot.toJson(),
      'history': instance.history.map((e) => e.toJson()).toList(),
      'undoStack': instance.undoStack.map((e) => e.toJson()).toList(),
    };
