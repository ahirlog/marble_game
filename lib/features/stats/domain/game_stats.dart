import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../game/domain/game_config.dart';
import '../../game/domain/game_outcome.dart';
import '../../game/domain/player.dart';

part 'game_stats.freezed.dart';
part 'game_stats.g.dart';

@freezed
abstract class PvpStats with _$PvpStats {
  const factory PvpStats({
    @Default(0) int games,
    @Default(0) int playerOneWins,
    @Default(0) int playerTwoWins,
    @Default(0) int draws,
  }) = _PvpStats;

  factory PvpStats.fromJson(Map<String, dynamic> json) =>
      _$PvpStatsFromJson(json);
}

@freezed
abstract class CpuStats with _$CpuStats {
  const CpuStats._();

  const factory CpuStats({
    @Default(0) int wins,
    @Default(0) int losses,
    @Default(0) int draws,
    @Default(0) int currentStreak,
    @Default(0) int bestStreak,

    /// Fewest turns (both players) in a won game.
    int? fastestWinTurns,
  }) = _CpuStats;

  factory CpuStats.fromJson(Map<String, dynamic> json) =>
      _$CpuStatsFromJson(json);

  int get games => wins + losses + draws;

  double get winRate => games == 0 ? 0 : wins / games;
}

@freezed
abstract class GameStats with _$GameStats {
  const GameStats._();

  const factory GameStats({
    @Default(PvpStats()) PvpStats pvp,
    @Default(<AiDifficulty, CpuStats>{}) Map<AiDifficulty, CpuStats> cpu,
  }) = _GameStats;

  factory GameStats.fromJson(Map<String, dynamic> json) =>
      _$GameStatsFromJson(json);

  CpuStats cpuFor(AiDifficulty difficulty) =>
      cpu[difficulty] ?? const CpuStats();

  int get totalGames =>
      pvp.games + cpu.values.fold<int>(0, (sum, s) => sum + s.games);

  /// Returns stats updated with a finished game.
  GameStats record(
    GameConfig config,
    GameOutcome outcome, {
    required int turns,
  }) {
    if (!outcome.isOver) return this;
    if (!config.isVsCpu) {
      return copyWith(
        pvp: switch (outcome) {
          OutcomeWin(winner: Player.one) => pvp.copyWith(
            games: pvp.games + 1,
            playerOneWins: pvp.playerOneWins + 1,
          ),
          OutcomeWin(winner: Player.two) => pvp.copyWith(
            games: pvp.games + 1,
            playerTwoWins: pvp.playerTwoWins + 1,
          ),
          _ => pvp.copyWith(games: pvp.games + 1, draws: pvp.draws + 1),
        },
      );
    }

    final current = cpuFor(config.difficulty);
    final updated = switch (outcome) {
      OutcomeWin(:final winner) when winner == config.humanPlayer => () {
        final streak = current.currentStreak + 1;
        return current.copyWith(
          wins: current.wins + 1,
          currentStreak: streak,
          bestStreak: max(streak, current.bestStreak),
          fastestWinTurns: current.fastestWinTurns == null
              ? turns
              : min(turns, current.fastestWinTurns!),
        );
      }(),
      OutcomeWin() => current.copyWith(
        losses: current.losses + 1,
        currentStreak: 0,
      ),
      _ => current.copyWith(draws: current.draws + 1, currentStreak: 0),
    };
    return copyWith(
      cpu: <AiDifficulty, CpuStats>{...cpu, config.difficulty: updated},
    );
  }
}
