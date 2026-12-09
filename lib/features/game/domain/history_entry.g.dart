// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlacedEntry _$PlacedEntryFromJson(Map<String, dynamic> json) => PlacedEntry(
  turn: (json['turn'] as num).toInt(),
  player: $enumDecode(_$PlayerEnumMap, json['player']),
  position: Position.fromJson(json['position'] as Map<String, dynamic>),
  auto: json['auto'] as bool? ?? false,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$PlacedEntryToJson(PlacedEntry instance) =>
    <String, dynamic>{
      'turn': instance.turn,
      'player': _$PlayerEnumMap[instance.player]!,
      'position': instance.position.toJson(),
      'auto': instance.auto,
      'runtimeType': instance.$type,
    };

const _$PlayerEnumMap = {Player.one: 'one', Player.two: 'two'};

SkippedEntry _$SkippedEntryFromJson(Map<String, dynamic> json) => SkippedEntry(
  turn: (json['turn'] as num).toInt(),
  player: $enumDecode(_$PlayerEnumMap, json['player']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SkippedEntryToJson(SkippedEntry instance) =>
    <String, dynamic>{
      'turn': instance.turn,
      'player': _$PlayerEnumMap[instance.player]!,
      'runtimeType': instance.$type,
    };
