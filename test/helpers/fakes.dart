import 'dart:convert';

import 'package:flutter_riverpod/misc.dart';
import 'package:marble_game/core/services/audio_service.dart';
import 'package:marble_game/core/services/game_effects.dart';
import 'package:marble_game/core/services/haptics_service.dart';
import 'package:marble_game/core/services/key_value_store.dart';
import 'package:marble_game/features/game/application/ai_runner.dart';
import 'package:marble_game/features/game/application/game_timings.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/game_snapshot.dart';
import 'package:marble_game/features/game/domain/position.dart';
import 'package:marble_game/features/game/domain/saved_game.dart';

class RecordingEffects implements GameEffects {
  final List<GameEffect> emitted = <GameEffect>[];

  @override
  void emit(GameEffect effect) => emitted.add(effect);
}

class SilentSoundPlayer implements SoundPlayer {
  @override
  Future<void> preload() async {}

  @override
  void play(Sfx sfx) {}
}

class SilentHaptics implements Haptics {
  @override
  void play(HapticKind kind) {}
}

/// Synchronous AI that plays the first empty cell (reading order).
class FirstEmptyAi implements AiRunner {
  int calls = 0;

  @override
  Future<Position> chooseMove(GameSnapshot snapshot, AiDifficulty d) async {
    calls++;
    return snapshot.board.emptyPositions.first;
  }
}

/// Key/value store pre-filled with a saved game.
MemoryKeyValueStore storeWithSavedGame(SavedGame game) => MemoryKeyValueStore(
  <String, String>{'saved_game.v1': jsonEncode(game.toJson())},
);

List<Override> testOverrides({
  KeyValueStore? store,
  GameEffects? effects,
  AiRunner? ai,
  GameTimings timings = GameTimings.instant,
}) => <Override>[
  keyValueStoreProvider.overrideWithValue(store ?? MemoryKeyValueStore()),
  gameEffectsProvider.overrideWithValue(effects ?? RecordingEffects()),
  soundPlayerProvider.overrideWithValue(SilentSoundPlayer()),
  hapticsProvider.overrideWithValue(SilentHaptics()),
  aiRunnerProvider.overrideWithValue(ai ?? FirstEmptyAi()),
  gameTimingsProvider.overrideWithValue(timings),
];
