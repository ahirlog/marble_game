import 'dart:async';
import 'dart:math';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/game_constants.dart';
import '../../../core/services/game_effects.dart';
import '../../stats/application/stats_controller.dart';
import '../data/saved_game_repository.dart';
import '../domain/game_config.dart';
import '../domain/game_engine.dart';
import '../domain/game_outcome.dart';
import '../domain/game_snapshot.dart';
import '../domain/history_entry.dart';
import '../domain/position.dart';
import '../domain/saved_game.dart';
import 'ai_runner.dart';
import 'game_state.dart';
import 'game_timings.dart';

final gameControllerProvider = NotifierProvider.autoDispose
    .family<GameController, GameState, GameLaunch>(GameController.new);

/// Drives one match: turn sequence, animations timing, turn timer, CPU
/// opponent, undo, autosave and stats.
///
/// The rules themselves live in [GameEngine]; this class only orchestrates.
class GameController extends Notifier<GameState> {
  GameController(this.launch, {Random? random}) : _random = random ?? Random();

  final GameLaunch launch;
  final Random _random;

  /// Bumped whenever pending async work (animation waits, CPU search, timers)
  /// must be abandoned: new turn, undo, restart, dispose.
  int _epoch = 0;
  Timer? _timeoutTimer;
  final List<Timer> _tickTimers = <Timer>[];
  Completer<void>? _resumeGate;

  GameEffects get _effects => ref.read(gameEffectsProvider);
  GameTimings get _timings => ref.read(gameTimingsProvider);

  @override
  GameState build() {
    ref.onDispose(() {
      _epoch++;
      _cancelTimers();
      _resumeGate?.complete();
    });

    final saved = switch (launch.config) {
      null => ref.read(savedGameControllerProvider.notifier).load(),
      _ => null,
    };
    final initial = saved == null
        ? GameState.fresh(launch.config ?? const GameConfig())
        : GameState(
            config: saved.config,
            snapshot: saved.snapshot,
            board: saved.snapshot.board,
            history: saved.history,
            undoStack: saved.undoStack,
          );
    return _enterTurn(initial);
  }

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  /// Human move on [p]. Ignored unless it is a human's turn and the board is
  /// idle. Occupied cells trigger the "invalid" feedback.
  void play(Position p) {
    final s = state;
    if (!s.canInteract) return;
    if (!GameEngine.canPlace(s.snapshot, p)) {
      _effects.emit(GameEffect.invalid);
      state = s.copyWith(invalidTap: p, invalidTapCount: s.invalidTapCount + 1);
      return;
    }
    unawaited(_performMove(p));
  }

  /// Takes back the last human move (and the CPU reply in vs-CPU games).
  void undo() {
    final s = state;
    if (!s.canUndo) return;
    final stack = <GameSnapshot>[...s.undoStack];
    final history = <HistoryEntry>[...s.history];
    GameSnapshot target;
    do {
      target = stack.removeLast();
      history.removeLast();
    } while (s.config.isCpu(target.currentPlayer) && stack.isNotEmpty);

    _cancelTimers();
    _effects.emit(GameEffect.undo);
    state = _enterTurn(
      s.copyWith(
        snapshot: target,
        board: target.board,
        undoStack: stack,
        history: history,
        lastMarbleId: null,
        outcome: const GameOutcome.ongoing(),
        invalidTap: null,
      ),
    );
  }

  /// Starts over with the same configuration.
  void restart() {
    _epoch++;
    _cancelTimers();
    _releaseResumeGate();
    state = _enterTurn(GameState.fresh(state.config));
  }

  /// Freezes the turn timer and any pending CPU move.
  void pause() {
    final s = state;
    if (s.isPaused || s.isFinished) return;
    _cancelTimers();
    final remaining = s.turnDeadline?.difference(clock.now());
    _resumeGate ??= Completer<void>();
    state = s.copyWith(
      isPaused: true,
      turnDeadline: null,
      pausedRemaining: remaining == null
          ? s.pausedRemaining
          : (remaining.isNegative ? Duration.zero : remaining),
    );
  }

  void resume() {
    final s = state;
    if (!s.isPaused) return;
    final remaining = s.pausedRemaining;
    state = s.copyWith(
      isPaused: false,
      pausedRemaining: null,
      turnDeadline: remaining == null ? null : clock.now().add(remaining),
    );
    _releaseResumeGate();
    if (state.phase == GamePhase.awaitingInput) _scheduleTimers(_epoch);
  }

  // ---------------------------------------------------------------------------
  // Turn sequence
  // ---------------------------------------------------------------------------

  /// Prepares [s] for the turn of `s.currentPlayer` and schedules the turn's
  /// side effects (autosave, timer, CPU) for right after the state is set.
  GameState _enterTurn(GameState s) {
    final epoch = ++_epoch;
    final cpu = s.config.isCpu(s.currentPlayer);
    final length = s.turnLength;
    final timed = !cpu && length != null;
    final next = s.copyWith(
      phase: cpu ? GamePhase.cpuThinking : GamePhase.awaitingInput,
      turnDeadline: timed && !s.isPaused ? clock.now().add(length) : null,
      pausedRemaining: timed && s.isPaused ? length : null,
    );
    // Runs after the caller assigned `state` (also valid inside build()).
    scheduleMicrotask(() => _afterEnterTurn(epoch));
    return next;
  }

  void _afterEnterTurn(int epoch) {
    if (!_alive(epoch)) return;
    _autosave();
    if (state.phase == GamePhase.cpuThinking) {
      unawaited(_runCpuTurn(epoch));
    } else {
      _scheduleTimers(epoch);
    }
  }

  Future<void> _performMove(Position p, {bool auto = false}) async {
    final epoch = ++_epoch;
    _cancelTimers();
    final s = state;
    final result = GameEngine.applyMove(s.snapshot, p);

    _effects.emit(GameEffect.place);
    state = s.copyWith(
      phase: GamePhase.placing,
      board: result.afterPlace,
      lastMarbleId: result.marble.id,
      turnDeadline: null,
      pausedRemaining: null,
      invalidTap: null,
      history: <HistoryEntry>[
        ...s.history,
        HistoryEntry.placed(
          turn: s.turn,
          player: s.currentPlayer,
          position: p,
          auto: auto,
        ),
      ],
      undoStack: <GameSnapshot>[...s.undoStack, s.snapshot],
    );

    await _wait(_timings.place);
    if (!_alive(epoch)) return;
    _effects.emit(GameEffect.rotate);
    state = state.copyWith(
      phase: GamePhase.rotating,
      board: result.afterRotate,
    );

    await _wait(_timings.rotate);
    if (!_alive(epoch)) return;

    if (result.outcome.isOver) {
      _finish(result);
    } else {
      state = _enterTurn(
        state.copyWith(snapshot: result.next, board: result.next.board),
      );
    }
  }

  void _finish(MoveResult result) {
    _cancelTimers();
    final s = state;
    state = s.copyWith(
      snapshot: result.next,
      board: result.next.board,
      phase: GamePhase.finished,
      outcome: result.outcome,
      turnDeadline: null,
      pausedRemaining: null,
    );
    ref
        .read(statsControllerProvider.notifier)
        .record(s.config, result.outcome, turns: result.next.turn - 1);
    ref.read(savedGameControllerProvider.notifier).clear();
    _effects.emit(switch (result.outcome) {
      OutcomeWin(:final winner) when s.config.isCpu(winner) => GameEffect.lose,
      OutcomeWin() => GameEffect.win,
      _ => GameEffect.draw,
    });
  }

  Future<void> _runCpuTurn(int epoch) async {
    final s = state;
    Position move;
    try {
      (move, _) = await (
        ref.read(aiRunnerProvider).chooseMove(s.snapshot, s.config.difficulty),
        _wait(_timings.cpuMinThink),
      ).wait;
    } on Object catch (e, st) {
      debugPrint('AI failed, playing randomly: $e\n$st');
      move = _randomEmpty(s.snapshot);
    }
    if (!_alive(epoch)) return;
    if (_resumeGate != null) {
      await _resumeGate!.future;
      if (!_alive(epoch)) return;
    }
    await _performMove(move);
  }

  void _onTimeout(int epoch) {
    if (!_alive(epoch)) return;
    final s = state;
    if (s.phase != GamePhase.awaitingInput || s.isPaused) return;
    switch (s.config.timeoutBehavior) {
      case TimeoutBehavior.randomMove:
        unawaited(_performMove(_randomEmpty(s.snapshot), auto: true));
      case TimeoutBehavior.skipTurn:
        _effects.emit(GameEffect.invalid);
        final next = GameEngine.skipTurn(s.snapshot);
        state = _enterTurn(
          s.copyWith(
            snapshot: next,
            board: next.board,
            history: <HistoryEntry>[
              ...s.history,
              HistoryEntry.skipped(turn: s.turn, player: s.currentPlayer),
            ],
            undoStack: <GameSnapshot>[...s.undoStack, s.snapshot],
          ),
        );
    }
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  void _scheduleTimers(int epoch) {
    _cancelTimers();
    final deadline = state.turnDeadline;
    if (deadline == null || state.isPaused) return;
    final remaining = deadline.difference(clock.now());
    _timeoutTimer = Timer(remaining, () => _onTimeout(epoch));
    for (var sec = 1; sec <= GameConstants.warningSeconds; sec++) {
      final at = remaining - Duration(seconds: sec);
      if (at <= Duration.zero) continue;
      _tickTimers.add(
        Timer(at, () {
          if (_alive(epoch) && !state.isPaused) _effects.emit(GameEffect.tick);
        }),
      );
    }
  }

  void _cancelTimers() {
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
    for (final t in _tickTimers) {
      t.cancel();
    }
    _tickTimers.clear();
  }

  void _releaseResumeGate() {
    final gate = _resumeGate;
    _resumeGate = null;
    if (gate != null && !gate.isCompleted) gate.complete();
  }

  void _autosave() {
    final s = state;
    final saved = ref.read(savedGameControllerProvider.notifier);
    if (s.isFinished || s.history.isEmpty) {
      // Nothing worth resuming; a fresh game also replaces an old save.
      saved.clear();
      return;
    }
    saved.save(
      SavedGame(
        config: s.config,
        snapshot: s.snapshot,
        history: s.history,
        undoStack: s.undoStack,
      ),
    );
  }

  Position _randomEmpty(GameSnapshot snapshot) {
    final empties = snapshot.board.emptyPositions.toList();
    return empties[_random.nextInt(empties.length)];
  }

  bool _alive(int epoch) => ref.mounted && epoch == _epoch;

  static Future<void> _wait(Duration d) =>
      d == Duration.zero ? Future<void>.value() : Future<void>.delayed(d);
}
