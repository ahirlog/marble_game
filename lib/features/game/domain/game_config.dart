import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/constants/game_constants.dart';
import 'player.dart';

part 'game_config.freezed.dart';
part 'game_config.g.dart';

enum GameMode { pvp, vsCpu }

enum AiDifficulty { easy, medium, hard }

/// What happens when a player's turn timer runs out.
enum TimeoutBehavior {
  /// The turn passes to the opponent without a move or rotation.
  skipTurn,

  /// A marble is placed on a random empty cell for the player.
  randomMove,
}

/// Rules and participants of one match.
@freezed
abstract class GameConfig with _$GameConfig {
  const GameConfig._();

  const factory GameConfig({
    @Default(GameMode.pvp) GameMode mode,
    @Default(AiDifficulty.medium) AiDifficulty difficulty,

    /// Side controlled by the human in [GameMode.vsCpu]. Player one moves first.
    @Default(Player.one) Player humanPlayer,

    /// Turn length in seconds, `0` for no timer. (Not nullable: a JSON
    /// `null` would deserialize back to the default.)
    @Default(GameConstants.defaultTurnSeconds) int turnSeconds,
    @Default(TimeoutBehavior.skipTurn) TimeoutBehavior timeoutBehavior,
  }) = _GameConfig;

  factory GameConfig.fromJson(Map<String, dynamic> json) =>
      _$GameConfigFromJson(json);

  bool get isVsCpu => mode == GameMode.vsCpu;

  Player get cpuPlayer => humanPlayer.opponent;

  bool isCpu(Player player) => isVsCpu && player == cpuPlayer;

  bool get hasTimer => turnSeconds > 0;
}
