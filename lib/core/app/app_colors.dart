import 'package:flutter/material.dart';

/// ألوان التصميم من Figma.
/// القيم مأخوذة من شاشات FruitLens الستة (393 × 852).
abstract final class AppColors {
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const grey = Color(0xFF9E9E9E);
  static const error = Color(0xFFF44336);
  static const errorBorder = Color(0xFFFFCDD2);
  static const overlayBlack54 = Color(0x8A000000);
  static const dialogScrim = Color(0x59000000);
  static const dialogShadow = Color(0x24000000);

  /// الأخضر الداكن للعناوين.
  static const darkGreen = Color(0xFF00470E);

  /// الأخضر المميز داخل العنوان.
  static const brightGreen = Color(0xFF1B8630);

  /// لون الأزرار الرئيسي.
  static const buttonGreen = Color(0xFF005411);

  /// لون النص فوق الزر الرئيسي.
  static const onPrimary = Color(0xFFEAFBF0);

  static const subtitleDark = Color(0xFF2B2B2B);
  static const cardSubtitle = Color(0xFF555555);
  static const sourceSubtitle = Color(0xFF606060);

  static const cardBackground = Color(0xFFF3F5EB);
  static const resultCardBackground = Color(0xFFF5F8EF);
  static const confidenceBackground = Color(0xFFE8F5E9);
  static const cardBorder = Color(0xFFD9D9D9);

  /// طبقة أسفل شاشة البداية (شفافية تقارب 80%).
  static const splashOverlay = Color(0xCCFAFAFA);

  /// الشريط الأبيض فوق صورة سلة الفاكهة (شفافية تقارب 94%).
  static const welcomeOverlay = Color(0xF0FFFFFF);

  /// لون كلمة Loading... (شفافية تقارب 32%).
  static const loadingGreen = Color(0x5200470E);

  // ألوان موجودة في المشروع الحالي وليست قيمًا ظاهرة في التصميم.
  // اتسابت هنا عشان الشاشات الحالية ما تتكسرش، وتراجعها بعدين.
  static const pickerBackground = Color(0xFFFCFCFC);
  static const pickerBorder = Color(0xFFE0E4E0);
  static const cardIconDark = Color(0xFF1F1F1F);
  static const splashFade = Color(0xFFAFC6B6);
}
