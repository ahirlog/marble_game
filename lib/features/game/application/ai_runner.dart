import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/ai/ai_strategy.dart';
import '../domain/game_config.dart';
import '../domain/game_snapshot.dart';
import '../domain/position.dart';

abstract interface class AiRunner {
  Future<Position> chooseMove(GameSnapshot snapshot, AiDifficulty difficulty);
}

final aiRunnerProvider = Provider<AiRunner>((ref) => IsolateAiRunner());

/// Runs the search on a background isolate so the UI keeps animating.
/// On the web `compute` falls back to the main thread.
final class IsolateAiRunner implements AiRunner {
  IsolateAiRunner({Random? random}) : _random = random ?? Random();

  final Random _random;

  @override
  Future<Position> chooseMove(GameSnapshot snapshot, AiDifficulty difficulty) =>
      compute(computeAiMove, (
        difficulty: difficulty,
        snapshot: snapshot,
        seed: _random.nextInt(1 << 31),
      ));
}
