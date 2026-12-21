import 'dart:math' as math;

import 'package:flutter/material.dart';

/// المقاسات والمسافات والزوايا من التصميم.
/// كل القيم على مقاس شاشة التصميم 393 × 852،
/// وعند الاستخدام حط .w بعد العرض و.h بعد الارتفاع
/// و.r بعد نصف قطر الزوايا، بحزمة flutter_screenutil.
abstract final class AppSpacing {
  static const designWidth = 393.0;
  static const designHeight = 852.0;

  static const pagePadding = 24.0;
  static const cardPadding = 16.0;
  static const iconTextGap = 14.0;

  static const buttonRadius = 16.0;
  static const cardRadius = 20.0;
  static const dialogRadius = 28.0;
  static const pillRadius = 21.0;

  static const primaryButtonHeight = 56.0;
  static const addImageButtonHeight = 58.8;
  static const classifyButtonHeight = 50.0;
  static const dialogButtonHeight = 42.0;

  static const sourceCardHeight = 70.0;
  static const sourceIconSize = 42.0;
  static const resultRowHeight = 50.0;
  static const resultIconSize = 24.0;

  static const dashedBoxWidth = 310.0;
  static const dashedBoxHeight = 189.0;
  static const dashedBorderWidth = 1.5;

  // صندوق الشعار في Figma مقاسه 176 وفيه مساحة فارغة حوالين التفاحة.
  // ده مش عرض الشعار اللي بيبان، فمتستخدموش كعرض في الشاشة.
  static const logoImageBoxSize = 176.0;

  /// عرض الشعار اللي بيبان فعليًا، كما اتظبط في المشروع.
  static const visibleLogoWidth = 112.0;

  // صورة سلة الفاكهة مصممة تملأ الصندوق ده مع قص بصري،
  // يعني BoxFit.cover مع نفس نسبة العرض للارتفاع، مش contain.
  static const welcomeBasketWidth = 360.0;
  static const welcomeBasketHeight = 327.0;

  // العرض اللي السلة بتظهر بيه فعليًا في الشاشة (أصغر من صندوق
  // التصميم، زي ما كانت قبل قصّ الفراغ الشفاف من الصورة).
  static const welcomeBasketDisplayWidth = 305.0;
  static const welcomeBasketDisplayHeight = 239.0;

  // مقاسات متكررة في الشاشات، بأسماء معبّرة عن مكانها.
  static const maxContentWidth = 520.0;
  static const smallButtonRadius = 12.0;
  static const sheetRadius = 24.0;
  static const sheetPadding = 20.0;
  static const cornerLogoSize = 100.0;
  static const headerSubtitleWidth = 360.0;
  static const defaultHeaderSubtitleWidth = 260.0;
  static const getStartedSubtitleWidth = 250.0;
  static const getStartedButtonWidth = 263.0;
  // صورة الفاكهة تحت صندوق إضافة صورة: عرضها عرض الشاشة
  // ناقص حشوة الصفحة من الناحيتين (393 - 24 - 24)،
  // وبتقعد تحت بمسافة pagePadding من آخر الشاشة.
  static const addImageIllustrationWidth = 345.0;
  static const identifyButtonWidth = 248.0;
  static const identifyButtonHeight = 48.0;
  static const resultImageHeight = 170.0;
  static const topBarIconSize = 30.0;
  static const placeholderIconSize = 46.0;
  static const sourceLeadingIconSize = 24.0;
  static const dialogWidth = 330.0;
  static const dialogMinHeight = 310.0;
  static const dialogButtonWidth = 299.0;
  static const splashTopGap = 100.0;
  static const splashLoadingGap = 120.0;

  /// عامل القياس القديم قبل حزمة flutter_screenutil.
  /// اتساب عشان أي كود قديم بيستخدمه ما يتكسرش،
  /// والجديد يستخدم .w و.h و.sp و.r على طول.
  @Deprecated('Use flutter_screenutil .w/.h/.sp/.r instead')
  static double scaleFor(Size size) {
    return math
        .min(size.width / designWidth, size.height / designHeight)
        .clamp(0.75, 1.35)
        .toDouble();
  }
}
