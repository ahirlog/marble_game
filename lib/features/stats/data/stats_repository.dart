import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/key_value_store.dart';
import '../domain/game_stats.dart';

final statsRepositoryProvider = Provider<StatsRepository>(
  (ref) => StatsRepository(ref.watch(keyValueStoreProvider)),
);

class StatsRepository {
  StatsRepository(KeyValueStore store)
    : _doc = JsonDocumentStore<GameStats>(
        store: store,
        key: 'stats.v1',
        fromJson: GameStats.fromJson,
        toJson: (s) => s.toJson(),
      );

  final JsonDocumentStore<GameStats> _doc;

  GameStats load() => _doc.read() ?? const GameStats();

  Future<void> save(GameStats stats) => _doc.write(stats);

  Future<void> clear() => _doc.clear();
}
