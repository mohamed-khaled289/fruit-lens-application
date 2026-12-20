import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

/// أنماط النصوص من التصميم.
///
/// كل نمط بياخد عامل القياس scale، وهو نسبة مقاس الجهاز
/// لمقاس شاشة التصميم 393 × 852، عشان النص يكبر ويصغر مع الشاشة.
/// احسبه من AppSpacing.scaleFor(MediaQuery.sizeOf(context)).
abstract final class AppTextStyles {
  static TextStyle splashTitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 50 * scale,
      fontWeight: FontWeight.w700,
      height: 1,
      letterSpacing: 50 * 0.03 * scale,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle splashSubtitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 15 * scale,
      fontWeight: FontWeight.w400,
      height: 16 / 15,
      letterSpacing: 15 * 0.03 * scale,
      color: AppColors.subtitleDark,
    );
  }

  static TextStyle headline(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 40 * scale,
      fontWeight: FontWeight.w700,
      height: 1,
      letterSpacing: 40 * 0.03 * scale,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle subtitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 18 * scale,
      fontWeight: FontWeight.w400,
      height: 20 / 18,
      letterSpacing: 18 * 0.03 * scale,
      color: AppColors.subtitleDark,
    );
  }

  static TextStyle button(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 18 * scale,
      fontWeight: FontWeight.w700,
      height: 30 / 18,
      color: AppColors.onPrimary,
    );
  }

  static TextStyle sourceTitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 18 * scale,
      fontWeight: FontWeight.w700,
      height: 20 / 18,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle sourceSubtitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 12 * scale,
      fontWeight: FontWeight.w700,
      height: 20 / 12,
      color: AppColors.sourceSubtitle,
    );
  }

  static TextStyle fruitName(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 28 * scale,
      fontWeight: FontWeight.w700,
      letterSpacing: 28 * 0.03 * scale,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle confidence(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 15 * scale,
      fontWeight: FontWeight.w700,
      height: 14 / 15,
      letterSpacing: 15 * 0.03 * scale,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle resultLabel(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 16 * scale,
      fontWeight: FontWeight.w700,
      color: AppColors.cardSubtitle,
    );
  }

  static TextStyle topBarTitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 20 * scale,
      fontWeight: FontWeight.w700,
      height: 24 / 20,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle dialogTitle(double scale) {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 24 * scale,
      fontWeight: FontWeight.w700,
      height: 20 / 24,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle dialogBody(double scale) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 12 * scale,
      fontWeight: FontWeight.w400,
      height: 20 / 12,
      color: AppColors.cardSubtitle,
    );
  }
}
