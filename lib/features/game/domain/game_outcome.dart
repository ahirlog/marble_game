import 'package:freezed_annotation/freezed_annotation.dart';

import 'player.dart';
import 'position.dart';

part 'game_outcome.freezed.dart';
part 'game_outcome.g.dart';

enum DrawReason {
  /// Every cell is filled and nobody has a line.
  boardFull,

  /// The rotation completed a line for both players at once.
  bothAligned,
}

/// Result of evaluating the board after a turn.
@freezed
sealed class GameOutcome with _$GameOutcome {
  const GameOutcome._();

  const factory GameOutcome.ongoing() = OutcomeOngoing;

  /// [lines] holds every completed line of the winner (usually one).
  const factory GameOutcome.win({
    required Player winner,
    required List<List<Position>> lines,
  }) = OutcomeWin;

  const factory GameOutcome.draw({required DrawReason reason}) = OutcomeDraw;

  factory GameOutcome.fromJson(Map<String, dynamic> json) =>
      _$GameOutcomeFromJson(json);

  bool get isOver => this is! OutcomeOngoing;

  /// Cells belonging to a winning line, for highlighting.
  Set<Position> get winningCells => switch (this) {
    OutcomeWin(:final lines) => <Position>{for (final l in lines) ...l},
    _ => const <Position>{},
  };
}
