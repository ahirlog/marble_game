import 'package:freezed_annotation/freezed_annotation.dart';

import 'board.dart';
import 'player.dart';

part 'game_snapshot.freezed.dart';
part 'game_snapshot.g.dart';

/// Everything the rules need to continue a game from a given turn.
@freezed
abstract class GameSnapshot with _$GameSnapshot {
  const factory GameSnapshot({
    required Board board,
    @Default(Player.one) Player currentPlayer,

    /// Id given to the next placed marble.
    @Default(0) int nextMarbleId,

    /// 1-based number of the turn about to be played.
    @Default(1) int turn,
  }) = _GameSnapshot;

  factory GameSnapshot.initial() => GameSnapshot(board: Board.empty());

  factory GameSnapshot.fromJson(Map<String, dynamic> json) =>
      _$GameSnapshotFromJson(json);
}
