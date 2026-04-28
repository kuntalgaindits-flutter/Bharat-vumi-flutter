import 'package:flutter/cupertino.dart';

class ScreenUtils {
  static final ScreenUtils _instance = ScreenUtils._internal();

  factory ScreenUtils() => _instance;

  ScreenUtils._internal();

  /// =====================
  /// BASIC SCREEN SIZES
  /// =====================

  double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  Size screenSize(BuildContext context) => MediaQuery.of(context).size;

  /// =====================
  /// SAFE AREA SIZES
  /// =====================

  double safeWidth(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.size.width -
        mediaQuery.padding.left -
        mediaQuery.padding.right;
  }

  double safeHeight(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.size.height -
        mediaQuery.padding.top -
        mediaQuery.padding.bottom;
  }

  double statusBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.top;

  double bottomInset(BuildContext context) =>
      MediaQuery.of(context).padding.bottom;

  /// =====================
  /// RESPONSIVE DIMENSIONS
  /// =====================

  /// Height based on screen percentage
  double hp(BuildContext context, double percent) =>
      screenHeight(context) * percent / 100;

  /// Width based on screen percentage
  double wp(BuildContext context, double percent) =>
      screenWidth(context) * percent / 100;

  /// Dynamic height based on design reference
  double dynamicHeight(
    BuildContext context,
    double designHeight,
    double value,
  ) => (value * screenHeight(context)) / designHeight;

  /// Dynamic width based on design reference
  double dynamicWidth(BuildContext context, double designWidth, double value) =>
      (value * screenWidth(context)) / designWidth;

  /// =====================
  /// TEXT & SCALE FACTOR
  /// =====================

  double textScaleFactor(BuildContext context) =>
      MediaQuery.of(context).textScaleFactor;

  double scaledText(BuildContext context, double fontSize) =>
      fontSize * textScaleFactor(context);

  /// =====================
  /// DEVICE TYPE HELPERS
  /// =====================

  bool isMobile(BuildContext context) => screenWidth(context) < 600;

  bool isTablet(BuildContext context) =>
      screenWidth(context) >= 600 && screenWidth(context) < 1024;

  bool isDesktop(BuildContext context) => screenWidth(context) >= 1024;

  /// =====================
  /// ORIENTATION
  /// =====================

  bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;
}

Widget sizeHor(double height) => SizedBox(height: height);
Widget sizeVer(double width) => SizedBox(width: width);
Widget sizeXY(double h, double w) => SizedBox(height: h, width: h);
Widget sizeZ() => SizedBox.shrink();
Widget sizeO() => Spacer();
