import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/theme/app_textStyles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  /// =========================
  /// LIGHT THEME 🌿
  /// =========================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Montserrat',

    colorScheme: const ColorScheme(
      brightness: Brightness.light,

      primary: AppColors.leafGreen,
      onPrimary: AppColors.white,

      secondary: AppColors.mintGreen,
      onSecondary: AppColors.black,

      tertiary: AppColors.sunYellow,
      onTertiary: AppColors.black,

      error: AppColors.error,
      onError: AppColors.white,

      surface: AppColors.cardBackground,
      onSurface: AppColors.primaryText,
    ),

    scaffoldBackgroundColor: AppColors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.leafGreen,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.leafGreen,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.leafGreen,
        side: const BorderSide(color: AppColors.leafGreen),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.mintGreen.withOpacity(0.25),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.leafGreen, width: 1.5),
      ),
    ),

    cardTheme: CardThemeData(
      color: AppColors.cardBackground,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
    ),

    textTheme: TextTheme(
      // displayLarge: AppTextStyles.displayLarge,
      // displayMedium: AppTextStyles.displayMedium,
      headlineSmall: AppTextStyles.headingSmall,
      titleLarge: AppTextStyles.titleLarge,

      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      bodySmall: AppTextStyles.bodySmall,
    ),
  );

  /// =========================
  /// DARK THEME 🌑
  /// =========================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Montserrat',

    colorScheme: const ColorScheme.dark(
      brightness: Brightness.dark,
      primary: AppColors.leafGreen,
      onPrimary: AppColors.white,
      secondary: AppColors.mintGreen,
      onSecondary: AppColors.black,
      tertiary: AppColors.sunYellow,
      onTertiary: AppColors.black,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkPrimaryText,
    ),

    scaffoldBackgroundColor: AppColors.darkScaffoldBackground,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkCardBackground,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.leafGreen,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.leafGreen,
        side: const BorderSide(color: AppColors.leafGreen),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.leafGreen, width: 1.5),
      ),
    ),

    cardTheme: CardThemeData(
      color: AppColors.darkCardBackground,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.darkDivider,
      thickness: 1,
    ),

    textTheme: TextTheme(
      headlineSmall: AppTextStyles.headingSmall.copyWith(
        color: AppColors.darkPrimaryText,
      ),
      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.darkPrimaryText,
      ),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.darkPrimaryText,
      ),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.darkSecondaryText,
      ),
      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.darkSecondaryText,
      ),
    ),
  );
}
