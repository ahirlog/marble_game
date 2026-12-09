import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meta/meta.dart';

import '../../settings/application/settings_controller.dart';

/// Durations of the turn sequence. The controller waits for these so the
/// board animations and the game state stay in step.
@immutable
class GameTimings {
  const GameTimings({
    required this.place,
    required this.rotate,
    required this.resultDelay,
    required this.cpuMinThink,
  });

  /// Marble drop-in before the rings start moving.
  final Duration place;

  /// Ring rotation slide.
  final Duration rotate;

  /// Pause between the final rotation and the result sheet.
  final Duration resultDelay;

  /// Minimum time the CPU "thinks", so its moves feel natural.
  final Duration cpuMinThink;

  static const normal = GameTimings(
    place: Duration(milliseconds: 260),
    rotate: Duration(milliseconds: 480),
    resultDelay: Duration(milliseconds: 1100),
    cpuMinThink: Duration(milliseconds: 550),
  );

  static const reduced = GameTimings(
    place: Duration(milliseconds: 80),
    rotate: Duration(milliseconds: 160),
    resultDelay: Duration(milliseconds: 300),
    cpuMinThink: Duration(milliseconds: 300),
  );

  static const instant = GameTimings(
    place: Duration.zero,
    rotate: Duration.zero,
    resultDelay: Duration.zero,
    cpuMinThink: Duration.zero,
  );
}

final gameTimingsProvider = Provider<GameTimings>((ref) {
  final reduce = ref.watch(
    settingsControllerProvider.select((s) => s.reduceMotion),
  );
  return reduce ? GameTimings.reduced : GameTimings.normal;
});
