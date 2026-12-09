import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/key_value_store.dart';
import '../domain/app_settings.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(keyValueStoreProvider)),
);

class SettingsRepository {
  SettingsRepository(KeyValueStore store)
    : _doc = JsonDocumentStore<AppSettings>(
        store: store,
        key: 'settings.v1',
        fromJson: AppSettings.fromJson,
        toJson: (s) => s.toJson(),
      );

  final JsonDocumentStore<AppSettings> _doc;

  AppSettings load() => _doc.read() ?? const AppSettings();

  Future<void> save(AppSettings settings) => _doc.write(settings);
}
