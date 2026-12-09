import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/board.dart';
import '../domain/game_config.dart';
import '../domain/game_outcome.dart';
import '../domain/game_snapshot.dart';
import '../domain/history_entry.dart';
import '../domain/player.dart';
import '../domain/position.dart';

part 'game_state.freezed.dart';

/// Where the turn sequence currently is.
enum GamePhase {
  /// Waiting for the human whose turn it is.
  awaitingInput,

  /// A marble is dropping onto the board.
  placing,

  /// The rings are sliding counterclockwise.
  rotating,

  /// The CPU is choosing a move.
  cpuThinking,

  /// The game has ended; see [GameState.outcome].
  finished,
}

/// How a game screen was opened. `config == null` resumes the saved game.
@freezed
abstract class GameLaunch with _$GameLaunch {
  const factory GameLaunch({GameConfig? config}) = _GameLaunch;

  /// Continue the autosaved game.
  static const resume = GameLaunch();
}

@freezed
abstract class GameState with _$GameState {
  const GameState._();

  const factory GameState({
    required GameConfig config,

    /// Authoritative rules state for the turn being played.
    required GameSnapshot snapshot,

    /// Board shown on screen. Differs from `snapshot.board` while a move is
    /// animating (after the drop, then after the rotation).
    required Board board,
    @Default(GamePhase.awaitingInput) GamePhase phase,
    @Default(GameOutcome.ongoing()) GameOutcome outcome,

    /// Id of the most recently placed marble, for highlighting.
    int? lastMarbleId,
    @Default(<HistoryEntry>[]) List<HistoryEntry> history,

    /// Snapshot before each history entry (same length as [history]).
    @Default(<GameSnapshot>[]) List<GameSnapshot> undoStack,

    /// When the current human turn times out. `null` when no timer runs.
    DateTime? turnDeadline,

    /// Time left on the turn while paused.
    Duration? pausedRemaining,
    @Default(false) bool isPaused,

    /// Last rejected tap; [invalidTapCount] changes on every rejection so the
    /// UI can replay its shake animation.
    Position? invalidTap,
    @Default(0) int invalidTapCount,
  }) = _GameState;

  factory GameState.fresh(GameConfig config) {
    final snapshot = GameSnapshot.initial();
    return GameState(config: config, snapshot: snapshot, board: snapshot.board);
  }

  Player get currentPlayer => snapshot.currentPlayer;

  int get turn => snapshot.turn;

  bool get isCpuTurn => config.isCpu(currentPlayer);

  bool get isFinished => phase == GamePhase.finished;

  bool get isAnimating =>
      phase == GamePhase.placing || phase == GamePhase.rotating;

  /// Whether the board accepts taps right now.
  bool get canInteract =>
      phase == GamePhase.awaitingInput && !isPaused && !isCpuTurn;

  /// Whether [GameController.undo] would do anything.
  bool get canUndo =>
      canInteract && undoStack.any((s) => !config.isCpu(s.currentPlayer));

  /// Total turn length, or null if untimed.
  Duration? get turnLength =>
      config.hasTimer ? Duration(seconds: config.turnSeconds!) : null;
}
