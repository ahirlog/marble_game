import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/key_value_store.dart';
import '../domain/saved_game.dart';

final savedGameRepositoryProvider = Provider<SavedGameRepository>(
  (ref) => SavedGameRepository(ref.watch(keyValueStoreProvider)),
);

class SavedGameRepository {
  SavedGameRepository(KeyValueStore store)
    : _doc = JsonDocumentStore<SavedGame>(
        store: store,
        key: 'saved_game.v1',
        fromJson: SavedGame.fromJson,
        toJson: (g) => g.toJson(),
      );

  final JsonDocumentStore<SavedGame> _doc;

  SavedGame? load() => _doc.read();

  Future<void> save(SavedGame game) => _doc.write(game);

  Future<void> clear() => _doc.clear();
}

/// `true` while an unfinished game can be resumed.
///
/// All saving and clearing goes through this notifier so the Home screen's
/// "Continue" button stays in sync.
final savedGameControllerProvider = NotifierProvider<SavedGameController, bool>(
  SavedGameController.new,
);

class SavedGameController extends Notifier<bool> {
  SavedGameRepository get _repo => ref.read(savedGameRepositoryProvider);

  @override
  bool build() => _repo.load() != null;

  SavedGame? load() => _repo.load();

  void save(SavedGame game) {
    state = true;
    unawaited(_repo.save(game));
  }

  void clear() {
    state = false;
    unawaited(_repo.clear());
  }
}
