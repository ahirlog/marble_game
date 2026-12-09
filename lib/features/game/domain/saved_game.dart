import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_config.dart';
import 'game_snapshot.dart';
import 'history_entry.dart';

part 'saved_game.freezed.dart';
part 'saved_game.g.dart';

/// An unfinished game persisted so it can be resumed after a restart.
@freezed
abstract class SavedGame with _$SavedGame {
  const factory SavedGame({
    required GameConfig config,
    required GameSnapshot snapshot,
    @Default(<HistoryEntry>[]) List<HistoryEntry> history,
    @Default(<GameSnapshot>[]) List<GameSnapshot> undoStack,
  }) = _SavedGame;

  factory SavedGame.fromJson(Map<String, dynamic> json) =>
      _$SavedGameFromJson(json);
}
