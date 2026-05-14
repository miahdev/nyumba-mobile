import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Thème type « Appointa » : violet #5D3FD3, cartes arrondies, fond clair.
abstract final class AppColors {
  static const Color brand = Color(0xFF5D3FD3);
  static const Color background = Color(0xFFFFFFFF);

  /// Boutons pleins principaux (auth + actions).
  static const Color primaryButton = brand;
  static const Color purple = brand;
  static const Color purpleLight = Color(0xFFEDE9FE);
  static const Color border = Color(0xFFE5E7EB);
  static const Color hint = Color(0xFF9CA3AF);
  static const Color title = Color(0xFF111827);
  static const Color subtitle = Color(0xFF6B7280);
  static const Color success = Color(0xFF16A34A);
  static const Color warningSurface = Color(0xFFFFF7ED);
}

ThemeData buildAppTheme() {
  const borderRadius = BorderRadius.all(Radius.circular(14));

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF9FAFB),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      brightness: Brightness.light,
      primary: AppColors.brand,
      surface: AppColors.background,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.title,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.brand;
        }
        return null;
      }),
      side: const BorderSide(color: AppColors.border, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.border, width: 1.2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.border, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.brand, width: 1.5),
      ),
      hintStyle: const TextStyle(color: AppColors.hint, fontSize: 15),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: AppColors.title,
        height: 1.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.title,
      ),
      bodyMedium: TextStyle(
        fontSize: 15,
        color: AppColors.subtitle,
        height: 1.4,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.title,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.background,
      indicatorColor: AppColors.purpleLight,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
