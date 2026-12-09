import 'package:material_ui/material_ui.dart';

import 'game_colors.dart';

/// Builds the light and dark [ThemeData] used across the app.
abstract final class AppTheme {
  static const _seed = Color(0xFF5B5FEF);
  static const displayFont = 'Fredoka';
  static const bodyFont = 'Nunito';

  static ThemeData get light => _build(Brightness.light, GameColors.light);

  static ThemeData get dark => _build(Brightness.dark, GameColors.dark);

  static ThemeData _build(Brightness brightness, GameColors game) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
      surface: isDark ? const Color(0xFF141834) : const Color(0xFFFBF8F2),
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: brightness,
      fontFamily: bodyFont,
    );
    final text = _textTheme(base.textTheme, scheme);

    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: game.backgroundBottom,
      extensions: <ThemeExtension<dynamic>>[game],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerHigh.withValues(alpha: isDark ? 0.7 : 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: text.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: text.titleMedium,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          textStyle: text.labelLarge,
          minimumSize: const Size(48, 44),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: text.headlineSmall,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 20),
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base, ColorScheme scheme) {
    TextStyle? display(TextStyle? s, FontWeight w) =>
        s?.copyWith(fontFamily: displayFont, fontWeight: w, letterSpacing: 0);
    return base
        .copyWith(
          displayLarge: display(base.displayLarge, FontWeight.w700),
          displayMedium: display(base.displayMedium, FontWeight.w700),
          displaySmall: display(base.displaySmall, FontWeight.w700),
          headlineLarge: display(base.headlineLarge, FontWeight.w700),
          headlineMedium: display(base.headlineMedium, FontWeight.w600),
          headlineSmall: display(base.headlineSmall, FontWeight.w600),
          titleLarge: display(base.titleLarge, FontWeight.w600),
          titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          titleSmall: base.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        )
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
  }
}

extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  GameColors get gameColors => Theme.of(this).extension<GameColors>()!;
}
