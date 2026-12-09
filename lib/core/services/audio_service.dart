import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sound effects shipped in `assets/audio/` (see `tool/generate_sfx.py`).
enum Sfx { place, rotate, win, lose, draw, tick, invalid, tap }

abstract interface class SoundPlayer {
  Future<void> preload();
  void play(Sfx sfx);
}

final soundPlayerProvider = Provider<SoundPlayer>((ref) {
  final player = AudioPoolSoundPlayer();
  ref.onDispose(player.dispose);
  return player;
});

/// Low-latency SFX playback: one small [AudioPool] per effect.
final class AudioPoolSoundPlayer implements SoundPlayer {
  final Map<Sfx, AudioPool> _pools = <Sfx, AudioPool>{};
  Future<void>? _loading;

  @override
  Future<void> preload() => _loading ??= _load();

  Future<void> _load() async {
    for (final sfx in Sfx.values) {
      try {
        _pools[sfx] = await AudioPool.createFromAsset(
          path: 'audio/${sfx.name}.wav',
          maxPlayers: sfx == Sfx.place || sfx == Sfx.tap ? 4 : 2,
        );
      } on Object catch (e) {
        debugPrint('Could not load sound ${sfx.name}: $e');
      }
    }
  }

  @override
  void play(Sfx sfx) {
    final pool = _pools[sfx];
    if (pool == null) {
      unawaited(preload());
      return;
    }
    unawaited(
      pool.start().then<void>(
        (_) {},
        onError: (Object e) => debugPrint('Sound ${sfx.name} failed: $e'),
      ),
    );
  }

  Future<void> dispose() async {
    for (final pool in _pools.values) {
      await pool.dispose();
    }
    _pools.clear();
  }
}
