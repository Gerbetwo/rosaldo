import 'package:material_ui/material_ui.dart';

/// Material 3 high-contrast themes tailored for daylight and night driving.
abstract final class AppTheme {
  static const Color _brandSeed = Color(0xFF00A86B);

  /// Profit indicator color with high legibility on dark surfaces.
  static const Color profitPositive = Color(0xFF00C853);

  /// Loss or deficit indicator color.
  static const Color profitNegative = Color(0xFFFF5252);

  /// Warning or attention indicator color.
  static const Color warning = Color(0xFFFFB300);

  /// Returns a contrast-calibrated positive profit color for [brightness].
  static Color profitPositiveColor(Brightness brightness) {
    return brightness == Brightness.dark
        ? const Color(0xFF4ADE80)
        : const Color(0xFF007A3D);
  }

  /// Returns a contrast-calibrated negative profit/loss color for [brightness].
  static Color profitNegativeColor(Brightness brightness) {
    return brightness == Brightness.dark
        ? const Color(0xFFFF6B6B)
        : const Color(0xFFC62828);
  }

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _brandSeed,
      brightness: Brightness.light,
      contrastLevel: 0.5,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFF4F7F9),
      cardSurfaceColor: const Color(0xFFFFFFFF),
      cardOutlineColor: colorScheme.outlineVariant,
      navBackgroundColor: const Color(0xFFFFFFFF),
      isDark: false,
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _brandSeed,
      brightness: Brightness.dark,
      contrastLevel: 0.5,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF0A0E13),
      cardSurfaceColor: const Color(0xFF141B23),
      cardOutlineColor: const Color(0xFF283442),
      navBackgroundColor: const Color(0xFF10161D),
      isDark: true,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color cardSurfaceColor,
    required Color cardOutlineColor,
    required Color navBackgroundColor,
    required bool isDark,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scaffoldBackgroundColor,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: cardSurfaceColor,
        surfaceTintColor: Colors.transparent,
        elevation: isDark ? 0 : 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: cardOutlineColor.withValues(alpha: isDark ? 0.8 : 0.45),
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardSurfaceColor,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? const Color(0xFF17202A) : cardSurfaceColor,
        surfaceTintColor: Colors.transparent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 52),
          side: BorderSide(color: colorScheme.outline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? const Color(0xFF1A232E)
            : colorScheme.surfaceContainerLowest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      chipTheme: ChipThemeData(
        side: BorderSide(color: cardOutlineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      dividerTheme: DividerThemeData(
        color: cardOutlineColor.withValues(alpha: isDark ? 0.7 : 0.5),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: navBackgroundColor,
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: colorScheme.primaryContainer,
      ),
    );
  }
}
