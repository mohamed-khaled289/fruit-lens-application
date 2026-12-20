/// أسماء الخطوط المستخدمة في التصميم.
///
/// تنبيه: ملفات Poppins وInter ليست موجودة في المشروع بعد،
/// وليست معرّفة في pubspec.yaml. كتابة الاسم هنا وحدها لا تجعل
/// الخط يعمل؛ يلزم إضافة ملفات الخطوط وتعريفها أولًا.
/// انظر قسم TODO في ملف pubspec_additions.yaml.
abstract final class AppFonts {
  /// خط العناوين والنصوص الفرعية في التصميم.
  static const primary = 'Poppins';

  /// خط الأزرار والعناوين الصغيرة في التصميم.
  static const secondary = 'Inter';

  // موجود في المشروع الحالي ومعرّف في pubspec.yaml،
  // لكن التصميم لا يستخدمه في العناوين. اتساب للتوافق فقط.
  static const display = 'CormorantGaramond';
}
