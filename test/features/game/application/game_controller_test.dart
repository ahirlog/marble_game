import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/core/services/game_effects.dart';
import 'package:marble_game/core/services/key_value_store.dart';
import 'package:marble_game/features/game/application/game_controller.dart';
import 'package:marble_game/features/game/application/game_state.dart';
import 'package:marble_game/features/game/application/game_timings.dart';
import 'package:marble_game/features/game/data/saved_game_repository.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/game_outcome.dart';
import 'package:marble_game/features/game/domain/game_snapshot.dart';
import 'package:marble_game/features/game/domain/history_entry.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/position.dart';
import 'package:marble_game/features/game/domain/saved_game.dart';
import 'package:marble_game/features/stats/application/stats_controller.dart';

import '../../../helpers/fakes.dart';

/// Test harness around one game provider inside fake time.
class Harness {
  Harness(
    this.async, {
    GameLaunch launch = const GameLaunch(config: GameConfig()),
    KeyValueStore? store,
    GameTimings timings = GameTimings.instant,
  }) : provider = gameControllerProvider(launch) {
    container = ProviderContainer(
      overrides: testOverrides(
        store: store,
        effects: effects,
        ai: ai,
        timings: timings,
      ),
    );
    container.listen(provider, (_, _) {});
    async.flushMicrotasks();
  }

  final FakeAsync async;
  final NotifierProvider<GameController, GameState> provider;
  final effects = RecordingEffects();
  final ai = FirstEmptyAi();
  late final ProviderContainer container;

  GameState get state => container.read(provider);
  GameController get controller => container.read(provider.notifier);

  void play(int row, int col) {
    controller.play(Position(row, col));
    async.flushMicrotasks();
  }

  void dispose() => container.dispose();
}

void main() {
  test('starts awaiting player one with a running timer', () {
    fakeAsync((async) {
      final h = Harness(async);
      expect(h.state.phase, GamePhase.awaitingInput);
      expect(h.state.currentPlayer, Player.one);
      expect(
        h.state.turnDeadline!.difference(DateTime.now()).inSeconds,
        closeTo(10, 1),
      );
      h.dispose();
    });
  });

  test('a move drops, rotates and passes the turn', () {
    fakeAsync((async) {
      final h = Harness(async);
      h.play(0, 0);
      expect(h.state.phase, GamePhase.awaitingInput);
      expect(h.state.currentPlayer, Player.two);
      // (0,0) rotated counterclockwise to (1,0).
      expect(h.state.board.at(const Position(1, 0))?.owner, Player.one);
      expect(h.state.history.single, isA<PlacedEntry>());
      expect(h.effects.emitted, <GameEffect>[
        GameEffect.place,
        GameEffect.rotate,
      ]);
      expect(h.container.read(savedGameControllerProvider), isTrue);
      h.dispose();
    });
  });

  test('phases follow the animation timings', () {
    fakeAsync((async) {
      final h = Harness(async, timings: GameTimings.normal);
      h.controller.play(const Position(0, 0));
      expect(h.state.phase, GamePhase.placing);
      expect(h.state.board.at(const Position(0, 0)), isNotNull);
      async.elapse(GameTimings.normal.place);
      expect(h.state.phase, GamePhase.rotating);
      expect(h.state.board.at(const Position(1, 0)), isNotNull);
      async.elapse(GameTimings.normal.rotate);
      expect(h.state.phase, GamePhase.awaitingInput);
      h.dispose();
    });
  });

  test('taps are ignored while animating', () {
    fakeAsync((async) {
      final h = Harness(async, timings: GameTimings.normal);
      h.controller.play(const Position(0, 0));
      h.controller.play(const Position(2, 2));
      async.elapse(const Duration(seconds: 1));
      expect(h.state.history, hasLength(1));
      h.dispose();
    });
  });

  test('occupied cell gives invalid feedback', () {
    fakeAsync((async) {
      final h = Harness(async);
      h.play(0, 0);
      h.play(1, 0); // now occupied after rotation
      expect(h.state.invalidTapCount, 1);
      expect(h.state.invalidTap, const Position(1, 0));
      expect(h.effects.emitted.last, GameEffect.invalid);
      expect(h.state.currentPlayer, Player.two);
      h.dispose();
    });
  });

  test('timeout skips the turn and ticks during the last seconds', () {
    fakeAsync((async) {
      final h = Harness(async);
      async.elapse(const Duration(seconds: 10));
      expect(h.state.currentPlayer, Player.two);
      expect(h.state.history.single, isA<SkippedEntry>());
      expect(h.state.board.isEmpty, isTrue);
      expect(
        h.effects.emitted.where((e) => e == GameEffect.tick),
        hasLength(3),
      );
      h.dispose();
    });
  });

  test('timeout can place a random marble instead', () {
    fakeAsync((async) {
      final h = Harness(
        async,
        launch: const GameLaunch(
          config: GameConfig(timeoutBehavior: TimeoutBehavior.randomMove),
        ),
      );
      async.elapse(const Duration(seconds: 10));
      expect(h.state.board.marbles, hasLength(1));
      expect((h.state.history.single as PlacedEntry).auto, isTrue);
      expect(h.state.currentPlayer, Player.two);
      h.dispose();
    });
  });

  test('pause freezes the timer and resume continues it', () {
    fakeAsync((async) {
      final h = Harness(async);
      async.elapse(const Duration(seconds: 3));
      h.controller.pause();
      expect(h.state.pausedRemaining, const Duration(seconds: 7));
      async.elapse(const Duration(seconds: 30));
      expect(h.state.currentPlayer, Player.one);
      h.controller.resume();
      async.elapse(const Duration(seconds: 6));
      expect(h.state.currentPlayer, Player.one);
      async.elapse(const Duration(seconds: 1));
      expect(h.state.currentPlayer, Player.two);
      h.dispose();
    });
  });

  test('no timer when turnSeconds is null', () {
    fakeAsync((async) {
      final h = Harness(
        async,
        launch: const GameLaunch(config: GameConfig(turnSeconds: null)),
      );
      expect(h.state.turnDeadline, isNull);
      async.elapse(const Duration(minutes: 5));
      expect(h.state.history, isEmpty);
      h.dispose();
    });
  });

  group('vs CPU', () {
    const cpuConfig = GameConfig(mode: GameMode.vsCpu);

    test('CPU replies after the human move', () {
      fakeAsync((async) {
        final h = Harness(async, launch: const GameLaunch(config: cpuConfig));
        h.play(2, 2);
        async.flushMicrotasks();
        expect(h.ai.calls, 1);
        expect(h.state.history, hasLength(2));
        expect(h.state.currentPlayer, Player.one);
        expect(h.state.phase, GamePhase.awaitingInput);
        h.dispose();
      });
    });

    test('CPU opens when the human plays second', () {
      fakeAsync((async) {
        final h = Harness(
          async,
          launch: const GameLaunch(
            config: GameConfig(mode: GameMode.vsCpu, humanPlayer: Player.two),
          ),
        );
        async.flushMicrotasks();
        expect(h.state.history, hasLength(1));
        expect(h.state.currentPlayer, Player.two);
        expect(h.state.canUndo, isFalse);
        h.dispose();
      });
    });

    test('CPU waits while paused', () {
      fakeAsync((async) {
        final h = Harness(
          async,
          launch: const GameLaunch(config: cpuConfig),
          timings: GameTimings.normal,
        );
        h.play(2, 2);
        h.controller.pause();
        async.elapse(const Duration(seconds: 5));
        expect(h.state.history, hasLength(1));
        h.controller.resume();
        async.elapse(const Duration(seconds: 5));
        expect(h.state.history, hasLength(2));
        h.dispose();
      });
    });

    test('undo takes back the human move and the CPU reply', () {
      fakeAsync((async) {
        final h = Harness(async, launch: const GameLaunch(config: cpuConfig));
        h.play(2, 2);
        async.flushMicrotasks();
        h.controller.undo();
        async.flushMicrotasks();
        expect(h.state.board.isEmpty, isTrue);
        expect(h.state.history, isEmpty);
        expect(h.state.currentPlayer, Player.one);
        h.dispose();
      });
    });
  });

  test('undo in PvP takes back one move', () {
    fakeAsync((async) {
      final h = Harness(async);
      h.play(0, 0);
      h.play(2, 2);
      h.controller.undo();
      async.flushMicrotasks();
      expect(h.state.history, hasLength(1));
      expect(h.state.currentPlayer, Player.two);
      expect(h.state.board.marbles, hasLength(1));
      h.dispose();
    });
  });

  test('winning finishes the game, records stats and clears the save', () {
    fakeAsync((async) {
      final saved = SavedGame(
        config: const GameConfig(),
        snapshot: GameSnapshot(
          board: Board.fromAscii(<String>['.1..', '1...', '1...', '.2.2']),
          nextMarbleId: 10,
          turn: 6,
        ),
        history: const <HistoryEntry>[
          HistoryEntry.skipped(turn: 5, player: Player.two),
        ],
      );
      final h = Harness(
        async,
        launch: GameLaunch.resume,
        store: storeWithSavedGame(saved),
      );
      expect(h.state.turn, 6);
      h.play(0, 0);
      expect(h.state.phase, GamePhase.finished);
      expect(h.state.outcome, isA<OutcomeWin>());
      expect(h.state.outcome.winningCells, hasLength(4));
      expect(h.effects.emitted.last, GameEffect.win);
      expect(h.container.read(statsControllerProvider).pvp.playerOneWins, 1);
      expect(h.container.read(savedGameControllerProvider), isFalse);
      // Further taps do nothing.
      h.play(3, 3);
      expect(h.state.history, hasLength(2));
      h.dispose();
    });
  });

  test('losing to the CPU plays the lose effect', () {
    fakeAsync((async) {
      // CPU (player two) only needs (0,0); FirstEmptyAi picks it.
      final saved = SavedGame(
        config: const GameConfig(mode: GameMode.vsCpu),
        snapshot: GameSnapshot(
          board: Board.fromAscii(<String>['.2..', '2...', '2...', '1..1']),
          currentPlayer: Player.two,
          nextMarbleId: 10,
          turn: 6,
        ),
      );
      final h = Harness(
        async,
        launch: GameLaunch.resume,
        store: storeWithSavedGame(saved),
      );
      async.flushMicrotasks();
      expect(h.state.phase, GamePhase.finished);
      expect(h.effects.emitted.last, GameEffect.lose);
      final stats = h.container.read(statsControllerProvider);
      expect(stats.cpuFor(AiDifficulty.medium).losses, 1);
      h.dispose();
    });
  });

  test('restart abandons an in-flight move', () {
    fakeAsync((async) {
      final h = Harness(async, timings: GameTimings.normal);
      h.controller.play(const Position(0, 0));
      async.elapse(const Duration(milliseconds: 100));
      h.controller.restart();
      async.elapse(const Duration(seconds: 2));
      expect(h.state.board.isEmpty, isTrue);
      expect(h.state.history, isEmpty);
      expect(h.state.phase, GamePhase.awaitingInput);
      h.dispose();
    });
  });
}
