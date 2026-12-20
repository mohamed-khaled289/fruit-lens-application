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
/// SvgPicture.asset(AppIcons.arrowRight, width: 20 * scale)
///
/// المسارات نفسها موجودة في app_assets.dart، والملف ده
/// بيجمع أسماء الأيقونات بس عشان الشاشات تقرأ أسهل.
abstract final class AppIcons {
  /// سهم زر Get started وبطاقات اختيار مصدر الصورة.
  static const arrowRight = 'assets/icons/arrow_right_icon.svg';

  /// سهم الرجوع في الشريط العلوي لشاشة النتيجة.
  static const arrowBack = 'assets/icons/arrow_back_icon.svg';

  /// أيقونة زر تصنيف صورة أخرى.
  static const reclassify = 'assets/icons/reclassify_icon.svg';

  /// أيقونة الصندوق المتقطع في شاشة إضافة صورة.
  static const imagePlaceholder = 'assets/icons/image_placeholder_icon.svg';

  /// أيقونة الكاميرا في بطاقة اختيار مصدر الصورة.
  static const camera = 'assets/icons/camera_icon.svg';

  /// أيقونة المعرض في بطاقة اختيار مصدر الصورة.
  static const gallery = 'assets/icons/gallery_icon.svg';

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
}
