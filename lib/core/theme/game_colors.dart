import 'package:material_ui/material_ui.dart';

/// Board and game-surface colours that Material's [ColorScheme] does not
/// cover. Read with `Theme.of(context).extension<GameColors>()!` or
/// `context.gameColors`.
@immutable
class GameColors extends ThemeExtension<GameColors> {
  const GameColors({
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.boardTop,
    required this.boardBottom,
    required this.boardEdge,
    required this.cellWell,
    required this.cellWellShade,
    required this.ringGuide,
    required this.winGlow,
    required this.danger,
    required this.warning,
    required this.success,
  });

  final Color backgroundTop;
  final Color backgroundBottom;
  final Color boardTop;
  final Color boardBottom;
  final Color boardEdge;
  final Color cellWell;
  final Color cellWellShade;
  final Color ringGuide;
  final Color winGlow;
  final Color danger;
  final Color warning;
  final Color success;

  static const dark = GameColors(
    backgroundTop: Color(0xFF181C3D),
    backgroundBottom: Color(0xFF0B0D1F),
    boardTop: Color(0xFF2A3070),
    boardBottom: Color(0xFF181C45),
    boardEdge: Color(0xFF3B4390),
    cellWell: Color(0xFF10132E),
    cellWellShade: Color(0xFF070818),
    ringGuide: Color(0x33A9B4FF),
    winGlow: Color(0xFFFFD54A),
    danger: Color(0xFFFF5A6E),
    warning: Color(0xFFFFB547),
    success: Color(0xFF3DDC97),
  );

  static const light = GameColors(
    backgroundTop: Color(0xFFF8F4EC),
    backgroundBottom: Color(0xFFE9E1D2),
    boardTop: Color(0xFFE7D6B4),
    boardBottom: Color(0xFFCDB68C),
    boardEdge: Color(0xFFB79C6C),
    cellWell: Color(0xFFBFA678),
    cellWellShade: Color(0xFF8E7548),
    ringGuide: Color(0x406B5330),
    winGlow: Color(0xFFFFB300),
    danger: Color(0xFFD7263D),
    warning: Color(0xFFE08A00),
    success: Color(0xFF14A06A),
  );

  @override
  GameColors copyWith({
    Color? backgroundTop,
    Color? backgroundBottom,
    Color? boardTop,
    Color? boardBottom,
    Color? boardEdge,
    Color? cellWell,
    Color? cellWellShade,
    Color? ringGuide,
    Color? winGlow,
    Color? danger,
    Color? warning,
    Color? success,
  }) => GameColors(
    backgroundTop: backgroundTop ?? this.backgroundTop,
    backgroundBottom: backgroundBottom ?? this.backgroundBottom,
    boardTop: boardTop ?? this.boardTop,
    boardBottom: boardBottom ?? this.boardBottom,
    boardEdge: boardEdge ?? this.boardEdge,
    cellWell: cellWell ?? this.cellWell,
    cellWellShade: cellWellShade ?? this.cellWellShade,
    ringGuide: ringGuide ?? this.ringGuide,
    winGlow: winGlow ?? this.winGlow,
    danger: danger ?? this.danger,
    warning: warning ?? this.warning,
    success: success ?? this.success,
  );

  @override
  GameColors lerp(GameColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return GameColors(
      backgroundTop: l(backgroundTop, other.backgroundTop),
      backgroundBottom: l(backgroundBottom, other.backgroundBottom),
      boardTop: l(boardTop, other.boardTop),
      boardBottom: l(boardBottom, other.boardBottom),
      boardEdge: l(boardEdge, other.boardEdge),
      cellWell: l(cellWell, other.cellWell),
      cellWellShade: l(cellWellShade, other.cellWellShade),
      ringGuide: l(ringGuide, other.ringGuide),
      winGlow: l(winGlow, other.winGlow),
      danger: l(danger, other.danger),
      warning: l(warning, other.warning),
      success: l(success, other.success),
    );
  }
}
