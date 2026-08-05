import 'package:flutter/material.dart';

abstract final class InstitutionalColors {
  static const navy = Color(0xFF071426);
  static const navySoft = Color(0xFF10233B);
  static const gold = Color(0xFFD8A936);
  static const goldLight = Color(0xFFF0CD70);
  static const graphite = Color(0xFF303030);
  static const background = Color(0xFFF4F1E8);
}

ThemeData institutionalTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: InstitutionalColors.gold,
    brightness: brightness,
  ).copyWith(
    primary: InstitutionalColors.gold,
    onPrimary: InstitutionalColors.navy,
    secondary: InstitutionalColors.navySoft,
    onSecondary: Colors.white,
    surface: isDark ? InstitutionalColors.graphite : Colors.white,
    onSurface: isDark ? Colors.white : InstitutionalColors.graphite,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: isDark
        ? InstitutionalColors.navy
        : InstitutionalColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: InstitutionalColors.navy,
      foregroundColor: InstitutionalColors.goldLight,
      centerTitle: true,
      elevation: 2,
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: InstitutionalColors.gold,
        foregroundColor: InstitutionalColors.navy,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? InstitutionalColors.gold
            : null,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? InstitutionalColors.gold.withValues(alpha: 0.45)
            : null,
      ),
    ),
    dividerTheme: DividerThemeData(
      color: InstitutionalColors.gold.withValues(alpha: 0.3),
    ),
  );
}
