import 'package:material_ui/material_ui.dart';

import '../../../core/utils/context_extensions.dart';
import '../domain/game_config.dart';
import '../domain/player.dart';

extension PlayerLabels on BuildContext {
  /// "You" / "CPU" against the computer, "Player 1" / "Player 2" otherwise.
  String playerName(GameConfig config, Player player) {
    if (!config.isVsCpu) return l10n.playerNumber(player.number);
    return config.isCpu(player) ? l10n.cpu : l10n.you;
  }

  String difficultyName(AiDifficulty d) => switch (d) {
    AiDifficulty.easy => l10n.difficultyEasy,
    AiDifficulty.medium => l10n.difficultyMedium,
    AiDifficulty.hard => l10n.difficultyHard,
  };

  String difficultyHint(AiDifficulty d) => switch (d) {
    AiDifficulty.easy => l10n.difficultyEasyHint,
    AiDifficulty.medium => l10n.difficultyMediumHint,
    AiDifficulty.hard => l10n.difficultyHardHint,
  };
}
