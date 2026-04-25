import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class AppTypography {
  static TextTheme create({
    required String fontFamily,
  }) {
    return TextTheme(
      displayLarge: _style(
        fontFamily: fontFamily,
        size: 57,
        weight: FontWeight.w400,
        height: 1.12,
        letterSpacing: -0.25,
      ),
      displayMedium: _style(
        fontFamily: fontFamily,
        size: 45,
        weight: FontWeight.w400,
        height: 1.15,
      ),
      displaySmall: _style(
        fontFamily: fontFamily,
        size: 36,
        weight: FontWeight.w400,
        height: 1.22,
      ),
      headlineLarge: _style(
        fontFamily: fontFamily,
        size: 32,
        weight: FontWeight.w400,
        height: 1.25,
      ),
      headlineMedium: _style(
        fontFamily: fontFamily,
        size: 28,
        weight: FontWeight.w400,
        height: 1.28,
      ),
      headlineSmall: _style(
        fontFamily: fontFamily,
        size: 24,
        weight: FontWeight.w400,
        height: 1.33,
      ),
      titleLarge: _style(
        fontFamily: fontFamily,
        size: 22,
        weight: FontWeight.w500,
        height: 1.27,
      ),
      titleMedium: _style(
        fontFamily: fontFamily,
        size: 16,
        weight: FontWeight.w500,
        height: 1.50,
        letterSpacing: 0.15,
      ),
      titleSmall: _style(
        fontFamily: fontFamily,
        size: 14,
        weight: FontWeight.w500,
        height: 1.42,
        letterSpacing: 0.1,
      ),
      bodyLarge: _style(
        fontFamily: fontFamily,
        size: 16,
        weight: FontWeight.w400,
        height: 1.45,
      ),
      bodyMedium: _style(
        fontFamily: fontFamily,
        size: 14,
        weight: FontWeight.w400,
        height: 1.40,
        letterSpacing: 0.25,
      ),
      bodySmall: _style(
        fontFamily: fontFamily,
        size: 12,
        weight: FontWeight.w400,
        height: 1.35,
        letterSpacing: 0.4,
      ),
      labelLarge: _style(
        fontFamily: fontFamily,
        size: 14,
        weight: FontWeight.w500,
        height: 1.35,
        letterSpacing: 0.1,
      ),
      labelMedium: _style(
        fontFamily: fontFamily,
        size: 12,
        weight: FontWeight.w500,
        height: 1.33,
        letterSpacing: 0.5,
      ),
      labelSmall: _style(
        fontFamily: fontFamily,
        size: 11,
        weight: FontWeight.w500,
        height: 1.30,
        letterSpacing: 0.5,
      ),
    );
  }

  static TextStyle _style({
    required String fontFamily,
    required double size,
    required FontWeight weight,
    required double height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size.sp,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      textBaseline: TextBaseline.alphabetic,
    );
  }
}