import 'package:material_ui/material_ui.dart';

import '../../features/game/domain/player.dart';
import '../../features/settings/domain/app_settings.dart';

/// Colours used to paint one player's marbles.
@immutable
class MarblePalette {
  const MarblePalette({
    required this.base,
    required this.light,
    required this.dark,
  });

  /// Body colour; also used as the player's accent in the UI.
  final Color base;

  /// Specular highlight side.
  final Color light;

  /// Shadow side and rim.
  final Color dark;

  /// Text/icon colour that reads on [base].
  Color get onBase =>
      base.computeLuminance() > 0.5 ? const Color(0xFF15172B) : Colors.white;
}

extension MarbleSkinPalette on MarbleSkin {
  MarblePalette paletteFor(Player player) => switch ((this, player)) {
    (MarbleSkin.ocean, Player.one) => const MarblePalette(
      base: Color(0xFF2F80ED),
      light: Color(0xFF9CCBFF),
      dark: Color(0xFF0B3C8C),
    ),
    (MarbleSkin.ocean, Player.two) => const MarblePalette(
      base: Color(0xFFFF6B4A),
      light: Color(0xFFFFC7AE),
      dark: Color(0xFFA8280E),
    ),
    (MarbleSkin.classic, Player.one) => const MarblePalette(
      base: Color(0xFF34374A),
      light: Color(0xFF9DA2BC),
      dark: Color(0xFF07080D),
    ),
    (MarbleSkin.classic, Player.two) => const MarblePalette(
      base: Color(0xFFE6E2D8),
      light: Color(0xFFFFFFFF),
      dark: Color(0xFF9F9787),
    ),
    (MarbleSkin.neon, Player.one) => const MarblePalette(
      base: Color(0xFF00C8F0),
      light: Color(0xFFC0F7FF),
      dark: Color(0xFF005E7A),
    ),
    (MarbleSkin.neon, Player.two) => const MarblePalette(
      base: Color(0xFFFF2E93),
      light: Color(0xFFFFB8DA),
      dark: Color(0xFF85003F),
    ),
  };
}
