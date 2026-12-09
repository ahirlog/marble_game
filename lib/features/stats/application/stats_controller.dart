import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/domain/game_config.dart';
import '../../game/domain/game_outcome.dart';
import '../data/stats_repository.dart';
import '../domain/game_stats.dart';

final statsControllerProvider = NotifierProvider<StatsController, GameStats>(
  StatsController.new,
);

class StatsController extends Notifier<GameStats> {
  @override
  GameStats build() => ref.read(statsRepositoryProvider).load();

  void record(GameConfig config, GameOutcome outcome, {required int turns}) {
    state = state.record(config, outcome, turns: turns);
    unawaited(ref.read(statsRepositoryProvider).save(state));
  }

  Future<void> reset() async {
    state = const GameStats();
    await ref.read(statsRepositoryProvider).clear();
  }
}
