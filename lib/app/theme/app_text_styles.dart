import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  // Font Families
  static const String fontNunito = 'Nunito';
  static const String fontNunitoSans = 'Nunito Sans';
  static const String fontPoppins = 'Poppins';

  // Heading & Titles (Nunito)
  static TextStyle get splashTitle => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w900,
    fontSize: 30.sp,
    height: 41 / 30,
  );

  static TextStyle get onboardingTitle => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w700,
    fontSize: 24.sp,
    height: 33 / 24,
  );

  static TextStyle get authTitle => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w700,
    fontSize: 25.sp,
    height: 34 / 25,
  );

  static TextStyle get dashboardLocation => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w600,
    fontSize: 20.sp,
    height: 27 / 20,
    letterSpacing: 0.04 * 20.sp,
  );

  // Body Text (Nunito / Nunito Sans)
  static TextStyle get splashTagline => TextStyle(
    fontFamily: fontNunitoSans,
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    height: 19 / 14,
  );

  static TextStyle get onboardingBody => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w400,
    fontSize: 18.sp,
    height: 25 / 18,
    letterSpacing: 0.04 * 18.sp,
  );

  // Auth & Navigation (Poppins)
  static TextStyle get poppinsRegular => TextStyle(
    fontFamily: fontPoppins,
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    height: 21 / 14,
    letterSpacing: 0.04 * 14.sp,
  );

  static TextStyle get poppinsSemiBold => TextStyle(
    fontFamily: fontPoppins,
    fontWeight: FontWeight.w600,
    fontSize: 14.sp,
    height: 21 / 14,
    letterSpacing: 0.04 * 14.sp,
  );

  static TextStyle get poppinsBold => TextStyle(
    fontFamily: fontPoppins,
    fontWeight: FontWeight.w700,
    fontSize: 16.sp,
    height: 24 / 16,
    letterSpacing: 0.04 * 16.sp,
  );

  static TextStyle get navbarLabel => TextStyle(
    fontFamily: fontPoppins,
    fontWeight: FontWeight.w500,
    fontSize: 10.sp,
    height: 15 / 10,
  );

  // Button Text
  static TextStyle get buttonLarge => TextStyle(
    fontFamily: fontNunitoSans,
    fontWeight: FontWeight.w600,
    fontSize: 17.sp,
    height: 23 / 17,
    letterSpacing: 0.04 * 17.sp,
  );

  static TextStyle get skipButton => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
    height: 25 / 18,
  );

  // Status Bar
  static TextStyle get statusBar => TextStyle(
    fontFamily: fontNunito,
    fontWeight: FontWeight.w700,
    fontSize: 15.sp,
    height: 20 / 15,
  );
}
