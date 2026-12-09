import 'dart:math';

import '../game_config.dart';
import '../game_snapshot.dart';
import '../position.dart';
import 'heuristic_ai.dart';
import 'minimax_ai.dart';
import 'random_ai.dart';

/// Picks a cell for the player whose turn it is in a snapshot.
abstract interface class AiStrategy {
  Position choose(GameSnapshot snapshot);
}

/// Factory for the strategy matching [difficulty].
AiStrategy strategyFor(AiDifficulty difficulty, {Random? random}) =>
    switch (difficulty) {
      AiDifficulty.easy => RandomAi(random: random),
      AiDifficulty.medium => HeuristicAi(random: random),
      AiDifficulty.hard => MinimaxAi(random: random),
    };

/// Serializable input for running the AI in a background isolate.
typedef AiRequest = ({
  AiDifficulty difficulty,
  GameSnapshot snapshot,
  int seed,
});

/// Isolate entry point (must be top-level for `compute`).
Position computeAiMove(AiRequest request) => strategyFor(
  request.difficulty,
  random: Random(request.seed),
).choose(request.snapshot);
