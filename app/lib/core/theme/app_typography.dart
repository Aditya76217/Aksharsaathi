import 'package:flutter/material.dart';
import 'app_colors.dart';

/// AksharSaathi Typography System
/// Supports dyslexia-friendly fonts with adjustable sizing and spacing.
class AppTypography {
  AppTypography._();

  // ── Font Families ──
  static const String fontDefault = 'NotoSans';
  static const String fontDyslexic = 'OpenDyslexic';
  static const String fontDevanagari = 'NotoSansDevanagari';

  // ── Base Font Sizes ──
  static const double fontSizeXS = 12.0;
  static const double fontSizeSM = 14.0;
  static const double fontSizeMD = 16.0;
  static const double fontSizeLG = 18.0;
  static const double fontSizeXL = 22.0;
  static const double fontSize2XL = 28.0;
  static const double fontSize3XL = 34.0;
  static const double fontSize4XL = 42.0;

  // ── Letter Spacing Options ──
  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.5;
  static const double letterSpacingExtraWide = 1.2;

  // ── Word Spacing Options ──
  static const double wordSpacingNormal = 0.0;
  static const double wordSpacingWide = 3.0;
  static const double wordSpacingExtraWide = 6.0;

  // ── Line Height Options ──
  static const double lineHeightTight = 1.3;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.8;
  static const double lineHeightLoose = 2.2;

  /// Generate TextTheme based on user preferences
  static TextTheme textTheme({
    String fontFamily = fontDefault,
    double fontSizeScale = 1.0,
    double letterSpacing = letterSpacingNormal,
    double wordSpacing = wordSpacingNormal,
    double lineHeight = lineHeightNormal,
    bool isDark = false,
  }) {
    final Color textColor =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final Color secondaryColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize4XL * fontSizeScale,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      displayMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize3XL * fontSizeScale,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize2XL * fontSizeScale,
        fontWeight: FontWeight.w600,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeXL * fontSizeScale,
        fontWeight: FontWeight.w600,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeLG * fontSizeScale,
        fontWeight: FontWeight.w600,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeMD * fontSizeScale,
        fontWeight: FontWeight.w600,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeLG * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeMD * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeSM * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeMD * fontSizeScale,
        fontWeight: FontWeight.w400,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeSM * fontSizeScale,
        fontWeight: FontWeight.w400,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: secondaryColor,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeXS * fontSizeScale,
        fontWeight: FontWeight.w400,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: secondaryColor,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeMD * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing + 0.5,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: textColor,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeSM * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing + 0.5,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: secondaryColor,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeXS * fontSizeScale,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing + 0.5,
        wordSpacing: wordSpacing,
        height: lineHeight,
        color: secondaryColor,
      ),
    );
  }
}
