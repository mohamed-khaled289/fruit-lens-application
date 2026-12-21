/// أيقونات التصميم كملفات SVG جاهزة في assets/icons.
///
/// تصدير الأيقونات الأصلية من Figma توقف عند حد استدعاءات
/// الخطة المجانية، فالأيقونات دي مرسومة بنفس أسلوب التصميم:
/// خط أخضر موحّد بزوايا دائرية، وأيقونتا الكاميرا والمعرض
/// والشعار بنفس شكلهم في التصميم. لو اتصدّرت الأصلية من
/// Figma بعدين، هتتبدّل الملفات بس من غير ما الشاشات تتغير.
///
/// الاستخدام بحزمة flutter_svg:
///
/// SvgPicture.asset(AppIcons.arrowRight,
///     width: AppSpacing.buttonArrowWidth)
///
/// المسارات نفسها موجودة في app_assets.dart، والملف ده
/// بيجمع أسماء الأيقونات بس عشان الشاشات تقرأ أسهل.
library;

import 'package:flutter/material.dart';

abstract final class AppIcons {
  /// سهم زر Get started وبطاقات اختيار مصدر الصورة.
  static const arrowRight = 'assets/icons/arrow-right.svg';

  /// سهم الرجوع في الشريط العلوي لشاشة النتيجة.
  static const arrowBack = 'assets/icons/arrow_back_icon.svg';

  /// أيقونة زر تصنيف صورة أخرى، ملفها الأصلي اللي ضافه المستخدم.
  static const reclassify = 'assets/icons/fi-br-refresh.svg';

  /// أيقونة الصندوق المتقطع في شاشة إضافة صورة.
  static const imagePlaceholder = 'assets/icons/gallaryicon.png';

  /// أيقونة الكاميرا في بطاقة اختيار مصدر الصورة.
  static const camera = 'assets/icons/camera.svg';

  /// ورقة زخرفية جنب عنوان FruitLens في شاشة البداية.
  static const splashTitleLeaf = 'assets/icons/splash_title_leaf.svg';

  /// أيقونة صف السعرات في شاشة النتيجة.
  static const calories = 'assets/icons/calories_icon.svg';

  /// أيقونة صف المنشأ في شاشة النتيجة.
  static const origin = 'assets/icons/origin_icon.svg';

  /// أيقونة صف اللون في شاشة النتيجة.
  static const color = 'assets/icons/color_icon.svg';

  /// أيقونة صف الموسم في شاشة النتيجة.
  static const season = 'assets/icons/season_icon.svg';

  /// أيقونة صف الطعم في شاشة النتيجة.
  static const taste = 'assets/icons/taste_icon.svg';

  /// أيقونة صف التخزين في شاشة النتيجة.
  static const storage = 'assets/icons/storage_icon.svg';

  // أيقونات جاهزة من مكتبة فلاتر نفسها.
  static const checked = Icons.check_box;
  static const brokenImage = Icons.image_not_supported;
  static const delete = Icons.delete_outline;
  static const edit = Icons.edit;
}
