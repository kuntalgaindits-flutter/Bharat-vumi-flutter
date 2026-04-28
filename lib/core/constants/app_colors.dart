// import 'package:flutter/material.dart';

// class AppColors {
//   /// Singleton instance
//   static final AppColors _instance = AppColors._internal();

//   /// Factory constructor
//   factory AppColors() => _instance;

//   /// Private constructor
//   AppColors._internal();

//   /// ======================
//   /// Primary Colors
//   /// ======================
//   static const Color leafGreen = Color(0xFF2E7D32);
//   static const Color mintGreen = Color(0xFFA5D6A7);
//   static const Color leafGreenLight = Color(0xFF0d986a);

//   /// ======================
//   /// Secondary Colors
//   /// ======================
//   static const Color earthBrown = Color(0xFF6D4C41);
//   static const Color offWhite = Color(0xFFF1F8E9);

//   /// ======================
//   /// Accent Colors
//   /// ======================
//   static const Color sunYellow = Color(0xFFFBC02D);

//   /// ======================
//   /// Text Colors
//   /// ======================
//   static const Color primaryText = Color(0xFF1B1B1B);
//   static const Color secondaryText = Color(0xFF616161);
//   static const Color disabledText = Color(0xFF9E9E9E);

//   /// ======================
//   /// Status Colors
//   /// ======================
//   static const Color success = leafGreen;
//   static const Color warning = Color(0xFFF9A825);
//   static const Color error = Color(0xFFD32F2F);
//   static const Color info = Color(0xFF0288D1);

//   /// ======================
//   /// Backgrounds & Surfaces
//   /// ======================
//   static const Color scaffoldBackground = offWhite;
//   static const Color cardBackground = Colors.white;
//   static const Color cardBackgroundLight = Color(0xFFDEEAD8);

//   /// ======================
//   /// Borders & Dividers
//   /// ======================
//   static const Color divider = Color(0xFFE0E0E0);
//   static const Color border = Color(0xFFBDBDBD);

//   /// ======================
//   /// Dark Mode Colors
//   /// ======================
//   static const Color darkScaffoldBackground = Color(0xFF121212);
//   static const Color darkCardBackground = Color(0xFF1E1E1E);
//   static const Color darkSurface = Color(0xFF252525);
//   static const Color darkDivider = Color(0xFF2C2C2C);
//   static const Color darkPrimaryText = Color(0xFFE0E0E0);
//   static const Color darkSecondaryText = Color(0xFF9E9E9E);

//   /// ======================
//   /// Common
//   /// ======================
//   static const Color white = Colors.white;
//   static const Color black = Colors.black;
//   static const Color transparent = Colors.transparent;
//   static const Color colorPrimaryText = Color(0xFF7f98ab);
//   static const Color gray7 = Color(0xFFCBCBCB);
//   static const Color gray3 = Color(0xFFE9E9E9);
// }

import 'package:flutter/material.dart';

class AppColors {
  static final AppColors _instance = AppColors._internal();
  factory AppColors() => _instance;
  AppColors._internal();

  /// ======================
  /// Primary Colors
  /// ======================
  static const Color leafGreen = Color(0xFF2E7D32);
  static const Color mintGreen = Color(0xFFA5D6A7);
  static const Color leafGreenLight = Color(0xFF0d986a);

  /// Dark mode gets a lighter, more vibrant green so it pops on dark surfaces
  static const Color leafGreenDark = Color(0xFF4CAF50);
  static const Color leafGreenDarkMuted = Color(0xFF388E3C);

  /// ======================
  /// Secondary Colors
  /// ======================
  static const Color earthBrown = Color(0xFF6D4C41);
  static const Color offWhite = Color(0xFFF1F8E9);

  /// ======================
  /// Accent Colors
  /// ======================
  static const Color sunYellow = Color(0xFFFBC02D);

  /// ======================
  /// Text Colors (Light)
  /// ======================
  static const Color primaryText = Color(0xFF1B1B1B);
  static const Color secondaryText = Color(0xFF616161);
  static const Color disabledText = Color(0xFF9E9E9E);

  /// ======================
  /// Status Colors
  /// ======================
  static const Color success = leafGreen;
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFD32F2F);
  static const Color info = Color(0xFF0288D1);

  /// ======================
  /// Backgrounds & Surfaces (Light)
  /// ======================
  static const Color scaffoldBackground = Colors.white;
  static const Color cardBackground = Colors.white;
  static const Color cardBackgroundLight = Color(0xFFDEEAD8);

  /// ======================
  /// Borders & Dividers
  /// ======================
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFBDBDBD);

  /// ======================
  /// Dark Mode — Surfaces
  /// Material dark uses elevation-based surface tinting.
  /// Each step is slightly lighter to convey depth.
  /// ======================

  /// True background — the deepest layer (scaffold, behind everything)
  static const Color darkScaffoldBackground = Color(0xFF0F1410);

  /// Level 1 — bottom nav, app bar
  static const Color darkSurface1 = Color(0xFF171D17);

  /// Level 2 — cards, bottom sheets, dialogs
  static const Color darkSurface2 = Color(0xFF1E271E);

  /// Level 3 — elevated cards, dropdowns, chips
  static const Color darkSurface3 = Color(0xFF243024);

  /// Keep old names mapped so existing code doesn't break
  static const Color darkCardBackground = darkSurface2;
  static const Color darkSurface = darkSurface3;

  /// ======================
  /// Dark Mode — Borders & Dividers
  /// ======================
  static const Color darkDivider = Color(0xFF2A352A);
  static const Color darkBorder = Color(0xFF354035);

  /// ======================
  /// Dark Mode — Text
  /// High contrast white for primary, softer for secondary/hint.
  /// Avoid pure white — it feels harsh on OLED.
  /// ======================
  static const Color darkPrimaryText = Color(0xFFECF3EC);
  static const Color darkSecondaryText = Color(0xFF8CA88C);
  static const Color darkDisabledText = Color(0xFF4E644E);
  static const Color darkHintText = Color(0xFF5E785E);

  /// ======================
  /// Dark Mode — Status (adjusted for dark bg)
  /// ======================
  static const Color darkSuccess = Color(0xFF66BB6A);
  static const Color darkWarning = Color(0xFFFFCA28);
  static const Color darkError = Color(0xFFEF5350);
  static const Color darkInfo = Color(0xFF29B6F6);

  /// ======================
  /// Common
  /// ======================
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color colorPrimaryText = Color(0xFF7f98ab);
  static const Color gray7 = Color(0xFFCBCBCB);
  static const Color gray3 = Color(0xFFE9E9E9);
}
