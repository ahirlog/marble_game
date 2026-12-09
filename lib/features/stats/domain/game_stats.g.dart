// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PvpStats _$PvpStatsFromJson(Map<String, dynamic> json) => _PvpStats(
  games: (json['games'] as num?)?.toInt() ?? 0,
  playerOneWins: (json['playerOneWins'] as num?)?.toInt() ?? 0,
  playerTwoWins: (json['playerTwoWins'] as num?)?.toInt() ?? 0,
  draws: (json['draws'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PvpStatsToJson(_PvpStats instance) => <String, dynamic>{
  'games': instance.games,
  'playerOneWins': instance.playerOneWins,
  'playerTwoWins': instance.playerTwoWins,
  'draws': instance.draws,
};

_CpuStats _$CpuStatsFromJson(Map<String, dynamic> json) => _CpuStats(
  wins: (json['wins'] as num?)?.toInt() ?? 0,
  losses: (json['losses'] as num?)?.toInt() ?? 0,
  draws: (json['draws'] as num?)?.toInt() ?? 0,
  currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
  bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
  fastestWinTurns: (json['fastestWinTurns'] as num?)?.toInt(),
);

Map<String, dynamic> _$CpuStatsToJson(_CpuStats instance) => <String, dynamic>{
  'wins': instance.wins,
  'losses': instance.losses,
  'draws': instance.draws,
  'currentStreak': instance.currentStreak,
  'bestStreak': instance.bestStreak,
  'fastestWinTurns': instance.fastestWinTurns,
};

_GameStats _$GameStatsFromJson(Map<String, dynamic> json) => _GameStats(
  pvp: json['pvp'] == null
      ? const PvpStats()
      : PvpStats.fromJson(json['pvp'] as Map<String, dynamic>),
  cpu:
      (json['cpu'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          $enumDecode(_$AiDifficultyEnumMap, k),
          CpuStats.fromJson(e as Map<String, dynamic>),
        ),
      ) ??
      const <AiDifficulty, CpuStats>{},
);

Map<String, dynamic> _$GameStatsToJson(_GameStats instance) =>
    <String, dynamic>{
      'pvp': instance.pvp.toJson(),
      'cpu': instance.cpu.map(
        (k, e) => MapEntry(_$AiDifficultyEnumMap[k]!, e.toJson()),
      ),
    };

const _$AiDifficultyEnumMap = {
  AiDifficulty.easy: 'easy',
  AiDifficulty.medium: 'medium',
  AiDifficulty.hard: 'hard',
};
