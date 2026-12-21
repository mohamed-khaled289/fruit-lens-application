import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

/// أنماط النصوص من التصميم.
///
/// أحجام الخطوط على مقاس شاشة التصميم 393 × 852،
/// وبتتظبط على مقاس الجهاز بحزمة flutter_screenutil
/// عن طريق .sp بعد كل حجم.
abstract final class AppTextStyles {
  static TextStyle splashTitle() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 52.sp,
      fontWeight: FontWeight.w800,
      height: 1,
      letterSpacing: (50 * 0.03).sp,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle splashSubtitle() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      height: 1.35,
      letterSpacing: (15 * 0.03).sp,
      color: AppColors.black,
    );
  }

  static TextStyle headline() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 42.sp,
      fontWeight: FontWeight.w900,
      height: 1.14,
      letterSpacing: (40 * 0.03).sp,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle subtitle() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 18.sp,
      fontWeight: FontWeight.w400,
      height: 1.3,
      letterSpacing: (18 * 0.03).sp,
      color: AppColors.black,
    );
  }

  static TextStyle button() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 18.sp,
      fontWeight: FontWeight.w700,
      height: 30 / 18,
      color: AppColors.onPrimary,
    );
  }

  static TextStyle sourceTitle() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 18.sp.clamp(13.0, 18.0),
      fontWeight: FontWeight.w700,
      height: 20 / 18,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle sourceSubtitle() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 16.sp.clamp(10.5, 14.5),
      fontWeight: FontWeight.w700,
      height: 20 / 12,
      color: AppColors.sourceSubtitle,
    );
  }

  static TextStyle fruitName() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 28.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: (28 * 0.03).sp,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle confidence() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 15.sp,
      fontWeight: FontWeight.w700,
      height: 14 / 15,
      letterSpacing: (15 * 0.03).sp,
      color: AppColors.buttonGreen,
    );
  }

  static TextStyle resultLabel() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 16.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.cardSubtitle,
    );
  }

  static TextStyle topBarTitle() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 20.sp,
      fontWeight: FontWeight.w700,
      height: 24 / 20,
      color: AppColors.darkGreen,
    );
  }

  static TextStyle dialogTitle() {
    return TextStyle(
      fontFamily: AppFonts.secondary,
      fontSize: 24.sp,
      fontWeight: FontWeight.w700,
      height: 20 / 24,
      color: AppColors.buttonGreen,
    );
  }

  /// كلمة Loading... في شاشة البداية، بمقاسات التصميم:
  /// حجم 22، وزن عادي، ارتفاع سطر 100%، وتباعد حروف
  /// ‎-4%‎، ولون أخضر داكن بشفافية تقارب 32%.
  /// خط التصميم Imprint MT Shadow مش موجود في المشروع،
  /// فبيتستخدم خط العرض الحالي لحد ما يضاف ملف الخط.
  static TextStyle loading() {
    return TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 22.sp,
      fontWeight: FontWeight.w400,
      height: 1,
      letterSpacing: (-22 * 0.04).sp,
      color: AppColors.loadingGreen,
    );
  }

  static TextStyle addImageButton() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 16.5.sp.clamp(13.0, 18.0),
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    );
  }

  /// زر التعرف على الفاكهة، نفس زر التصميم بخط أصغر.
  static TextStyle identifyButton() {
    return button().copyWith(fontSize: 16.sp);
  }

  /// الكلمة المميزة بالأخضر جوه العنوان.
  static TextStyle accentWord() {
    return const TextStyle(color: AppColors.brightGreen);
  }

  /// قيمة صف المعلومات في شاشة النتيجة.
  static TextStyle resultValue() {
    return resultLabel().copyWith(color: AppColors.subtitleDark);
  }

  static TextStyle dialogBody() {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      height: 20 / 12,
      color: AppColors.cardSubtitle,
    );
  }
}
