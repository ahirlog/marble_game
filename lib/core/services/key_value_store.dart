import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Minimal synchronous-read key/value storage.
///
/// Repositories depend on this instead of SharedPreferences directly, so tests
/// can use [MemoryKeyValueStore].
abstract interface class KeyValueStore {
  String? getString(String key);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

final class PrefsKeyValueStore implements KeyValueStore {
  PrefsKeyValueStore(this._prefs);

  final SharedPreferencesWithCache _prefs;

  static Future<PrefsKeyValueStore> create() async => PrefsKeyValueStore(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    ),
  );

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  @override
  Future<void> remove(String key) => _prefs.remove(key);
}

final class MemoryKeyValueStore implements KeyValueStore {
  MemoryKeyValueStore([Map<String, String>? initial])
    : values = <String, String>{...?initial};

  final Map<String, String> values;

  @override
  String? getString(String key) => values[key];

  @override
  Future<void> setString(String key, String value) async => values[key] = value;

  @override
  Future<void> remove(String key) async => values.remove(key);
}

/// Must be overridden in `main()` (and in tests).
final keyValueStoreProvider = Provider<KeyValueStore>(
  (ref) => throw UnimplementedError('keyValueStoreProvider not overridden'),
);

/// Stores one JSON document under [key]. Corrupt data reads as `null`.
class JsonDocumentStore<T> {
  JsonDocumentStore({
    required KeyValueStore store,
    required this.key,
    required this.fromJson,
    required this.toJson,
  }) : _store = store; // ignore: prefer_initializing_formals

  final KeyValueStore _store;
  final String key;
  final T Function(Map<String, dynamic>) fromJson;
  final Map<String, dynamic> Function(T) toJson;

  T? read() {
    final raw = _store.getString(key);
    if (raw == null) return null;
    try {
      return fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object catch (e) {
      debugPrint('Discarding unreadable "$key": $e');
      return null;
    }
  }

  Future<void> write(T value) =>
      _store.setString(key, jsonEncode(toJson(value)));

  Future<void> clear() => _store.remove(key);
}
