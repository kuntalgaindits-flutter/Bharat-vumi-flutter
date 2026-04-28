import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // Font weights
  static const FontWeight w400 = FontWeight.w400;
  static const FontWeight w500 = FontWeight.w500;
  static const FontWeight w600 = FontWeight.w600;
  static const FontWeight w700 = FontWeight.w700;
  static const FontWeight w800 = FontWeight.w800;

  // Font sizes
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s11 = 11;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s18 = 18;
  static const double s20 = 20;

  static const TextStyle base = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: w400,
    fontSize: s12,
    color: Colors.black,
  );

  static final TextStyle bodySmall = base.copyWith(
    fontWeight: w400,
    fontSize: s12,
    color: AppColors.primaryText,
    height: 1.0,
    letterSpacing: 0.0,
    fontStyle: FontStyle.normal,
  );

  static final TextStyle bodyMedium = base.copyWith(
    fontWeight: w600,
    fontSize: s14,
    color: AppColors.primaryText,
    height: 1.0,
    letterSpacing: 0.0,
    fontStyle: FontStyle.normal,
  );

  static final bodyMediumCyan = bodyMedium.copyWith(color: AppColors.info);

  // Other examples
  static final TextStyle bodyLarge = base.copyWith(
    fontSize: s16,
    fontWeight: w600,
  );
  static final TextStyle bodyLarge18 = base.copyWith(
    fontSize: s18,
    fontWeight: w600,
  );
  static final TextStyle bodyMedium600 = base.copyWith(
    fontSize: s12,
    fontWeight: w600,
  );
  static final TextStyle headingSmall = bodyLarge.copyWith(fontWeight: w500);
  static final TextStyle w50014 = base.copyWith(
    fontSize: s14,
    fontWeight: w500,
  );
  static final TextStyle titleLarge = base.copyWith(
    fontSize: s20,
    fontWeight: w700,
    color: AppColors.primaryText,
  );

  static final TextStyle profileNameTextStyle = bodyLarge.copyWith(
    fontStyle: FontStyle.normal,
    fontWeight: FontWeight.w700,
    fontSize: s20,
    height: 23 / s20, // line-height ÷ font-size
    letterSpacing: 0.1, // 0.1em ≈ 0.1 * fontSize
    color: Colors.white,
    shadows: [
      Shadow(
        offset: Offset(0, 4),
        blurRadius: 4,
        color: Color.fromRGBO(0, 0, 0, 0.25),
      ),
    ],
  );
  static final TextStyle xsBold = base.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: s10,
  );

  static final largeBold = base.copyWith(
    fontWeight: FontWeight.w700,
    fontSize: 20,
    height: 1.25,
    letterSpacing: 0,
  );

  static final fancyHeading = base.copyWith(
    color: AppColors.white,
    fontWeight: FontWeight.w700,
    fontSize: 18,
    height: 23 / 18,
    letterSpacing: 0,
  );

  static final transportText = base.copyWith(
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.normal,
    fontSize: 16,
    height: 1.0,
    letterSpacing: 0.04 * 16,
  );
  static final w50016 = base.copyWith(
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.normal,
    fontSize: 16,
    height: 1.0,
  );
  static final w40015 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 15,
    height: 1.0,
  );
  static final semiBoldText = transportText.copyWith(
    fontSize: 14,
    letterSpacing: 0,
  );
  static final lightText = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 12,
    height: 1.0,
    letterSpacing: 0.04 * 12,
  );

  static final lightText14 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 14,
  );
  static final lightText16 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 16,
  );
  static final lightText9 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 9,
  );
  static final lightText10 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 10,
  );

  static final lightText30 = base.copyWith(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: 30,
  );

  static final mediumBold = base.copyWith(
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 1.0,
    letterSpacing: 0,
  );

  static final mediumBold14 = mediumBold.copyWith(fontSize: 14);

  static final largeBold2 = base.copyWith(
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    fontSize: 20,
    height: 1.0,
    letterSpacing: 0.0,
  );
  static final largeBold18 = base.copyWith(
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    fontSize: 18,
    height: 1.0,
    letterSpacing: 0.0,
  );
  static final largeBold15 = base.copyWith(
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    fontSize: 15,
    height: 1.0,
    letterSpacing: 0.0,
  );
  static final largeBold16 = base.copyWith(
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    fontSize: 16,
    height: 1.0,
    letterSpacing: 0.0,
  );

  static final largeBold14 = largeBold2.copyWith(fontSize: 14);

  static final smallBtnText = base.copyWith(fontSize: s8, fontWeight: w600);

  static const TextStyle feedbackHeadingStyle = TextStyle(
    fontWeight: FontWeight.w800,
    fontStyle: FontStyle.normal,
    fontSize: 35,
    height: 52 / 45,
    letterSpacing: -2,
    textBaseline: TextBaseline.alphabetic,
    color: Colors.black,
  );
}
