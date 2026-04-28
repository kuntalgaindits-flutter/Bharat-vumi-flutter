import 'package:flutter/widgets.dart';

class ResponsiveConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late bool isTablet;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;

    screenHeight = size.height;
    screenWidth = size.width;
    isTablet = size.shortestSide >= 600;
  }

  static double width(double input) => (input / 360) * screenWidth;
  static double height(double input) => (input / 800) * screenHeight;
  static double scale(double fontSize) => (fontSize / 360) * screenWidth;
}

extension ResponsiveExtension on num {
  double get w => ResponsiveConfig.width(toDouble());
  double get h => ResponsiveConfig.height(toDouble());
  double get sp => ResponsiveConfig.scale(toDouble());
}

/// EXAMPLE USAGE
/// 
/// 
/// Text(
///   'Hello World',
///   style: TextStyle(
///     fontSize: 16.sp,
///   ),
/// )
/// 