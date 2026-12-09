import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HapticKind { light, medium, heavy, selection, error }

abstract interface class Haptics {
  void play(HapticKind kind);
}

final hapticsProvider = Provider<Haptics>((ref) => const SystemHaptics());

/// Uses the platform haptic engine through Flutter's [HapticFeedback].
final class SystemHaptics implements Haptics {
  const SystemHaptics();

  @override
  void play(HapticKind kind) => unawaited(switch (kind) {
    HapticKind.light => HapticFeedback.lightImpact(),
    HapticKind.medium => HapticFeedback.mediumImpact(),
    HapticKind.heavy => HapticFeedback.heavyImpact(),
    HapticKind.selection => HapticFeedback.selectionClick(),
    HapticKind.error => HapticFeedback.vibrate(),
  });
}
