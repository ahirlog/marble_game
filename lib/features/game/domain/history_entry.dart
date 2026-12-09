import 'package:freezed_annotation/freezed_annotation.dart';

import 'player.dart';
import 'position.dart';

part 'history_entry.freezed.dart';
part 'history_entry.g.dart';

/// One turn in the move log.
@freezed
sealed class HistoryEntry with _$HistoryEntry {
  const HistoryEntry._();

  /// [auto] is true when the move was made for the player after a timeout.
  const factory HistoryEntry.placed({
    required int turn,
    required Player player,
    required Position position,
    @Default(false) bool auto,
  }) = PlacedEntry;

  /// The player ran out of time and lost the turn.
  const factory HistoryEntry.skipped({
    required int turn,
    required Player player,
  }) = SkippedEntry;

  factory HistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$HistoryEntryFromJson(json);
}
