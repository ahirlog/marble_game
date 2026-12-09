import 'dart:math';

import '../game_snapshot.dart';
import '../position.dart';
import 'ai_strategy.dart';

/// Easy: any empty cell.
final class RandomAi implements AiStrategy {
  RandomAi({Random? random}) : _random = random ?? Random();

  final Random _random;

  @override
  Position choose(GameSnapshot snapshot) {
    final empties = snapshot.board.emptyPositions.toList();
    if (empties.isEmpty) throw StateError('No legal moves');
    return empties[_random.nextInt(empties.length)];
  }
}
