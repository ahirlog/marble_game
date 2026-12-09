// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_outcome.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OutcomeOngoing _$OutcomeOngoingFromJson(Map<String, dynamic> json) =>
    OutcomeOngoing($type: json['runtimeType'] as String?);

Map<String, dynamic> _$OutcomeOngoingToJson(OutcomeOngoing instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

OutcomeWin _$OutcomeWinFromJson(Map<String, dynamic> json) => OutcomeWin(
  winner: $enumDecode(_$PlayerEnumMap, json['winner']),
  lines: (json['lines'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>)
            .map((e) => Position.fromJson(e as Map<String, dynamic>))
            .toList(),
      )
      .toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$OutcomeWinToJson(OutcomeWin instance) =>
    <String, dynamic>{
      'winner': _$PlayerEnumMap[instance.winner]!,
      'lines': instance.lines
          .map((e) => e.map((e) => e.toJson()).toList())
          .toList(),
      'runtimeType': instance.$type,
    };

const _$PlayerEnumMap = {Player.one: 'one', Player.two: 'two'};

OutcomeDraw _$OutcomeDrawFromJson(Map<String, dynamic> json) => OutcomeDraw(
  reason: $enumDecode(_$DrawReasonEnumMap, json['reason']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$OutcomeDrawToJson(OutcomeDraw instance) =>
    <String, dynamic>{
      'reason': _$DrawReasonEnumMap[instance.reason]!,
      'runtimeType': instance.$type,
    };

const _$DrawReasonEnumMap = {
  DrawReason.boardFull: 'boardFull',
  DrawReason.bothAligned: 'bothAligned',
};
