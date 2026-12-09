// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameSnapshot _$GameSnapshotFromJson(Map<String, dynamic> json) =>
    _GameSnapshot(
      board: Board.fromJson(json['board'] as Map<String, dynamic>),
      currentPlayer:
          $enumDecodeNullable(_$PlayerEnumMap, json['currentPlayer']) ??
          Player.one,
      nextMarbleId: (json['nextMarbleId'] as num?)?.toInt() ?? 0,
      turn: (json['turn'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$GameSnapshotToJson(_GameSnapshot instance) =>
    <String, dynamic>{
      'board': instance.board.toJson(),
      'currentPlayer': _$PlayerEnumMap[instance.currentPlayer]!,
      'nextMarbleId': instance.nextMarbleId,
      'turn': instance.turn,
    };

const _$PlayerEnumMap = {Player.one: 'one', Player.two: 'two'};
