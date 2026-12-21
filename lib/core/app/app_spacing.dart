import 'package:flutter_screenutil/flutter_screenutil.dart';

/// المقاسات والمسافات والزوايا من التصميم.
///
/// كل قيمة هنا جاهزة للاستخدام على طول: التظبيط على مقاس
/// الجهاز بيحصل جوه الملف ده مرة واحدة بحزمة
/// flutter_screenutil، والشاشات بتستخدم الاسم بس من غير
/// أي علامة بعده. القيم مكتوبة على مقاس شاشة التصميم
/// 393 × 852، وبتطلع بنفس الرقم على الشاشة دي بالظبط.
abstract final class AppSpacing {
  static const designWidth = 393.0;
  static const designHeight = 852.0;

  /// أقصى عرض للمحتوى على الشاشات العريضة.
  /// ده سقف ثابت مش مقاس تصميم، فمش بيتصغّر ولا بيكبر
  /// مع الجهاز، وعشان كده ثابت مش متغير.
  static const maxContentWidth = 520.0;

  // حشوة الصفحة من الناحيتين ومن تحت.
  static double get pagePaddingWidth => 2.w;
  static double get pagePaddingHeight => 12.h;
  static double get illustrationBottomGapWithImage => 6.h;

  /// الحشوة الأفقية جوه الكروت.
  static double get cardPadding => 16.w;

  // المسافة بين الأيقونة والنص اللي جنبها.
  static double get iconTextGapWidth => 14.w;
  static double get iconTextGapHeight => 14.h;

  // زوايا العناصر.
  static double get buttonRadius => 16.r;
  static double get smallButtonRadius => 12.r;
  static double get cardRadius => 20.r;
  static double get dialogRadius => 28.r;
  static double get pillRadius => 21.r;
  static double get sheetRadius => 24.r;

  // ارتفاعات الأزرار.
  static double get primaryButtonHeight => 56.h;
  static double get addImageButtonHeight => 58.8.h;
  static double get classifyButtonHeight => 50.h;
  static double get dialogButtonHeight => 42.h;
  static double get identifyButtonHeight => 48.h;

  static double get sourceCardHeight => 70.h;
  static double get resultRowHeight => 50.h;

  // صندوق إضافة صورة المتقطع.
  static double get dashedBoxWidth => 310.w;
  static double get dashedBoxHeight => 189.h;
  static double get dashedBorderWidth => 1.5.r;
  static double get dashedBorderDashLength => 6.w;
  static double get dashedBorderGapLength => 4.w;

  /// المسافة اللي بتتشال من عرض الشاشة عشان الصندوق
  /// ما يلزقش في الحواف على الشاشات الضيقة.
  static double get dashedBoxSideInset => 36.w;

  // صندوق الشعار في Figma مقاسه 176 وفيه مساحة فارغة حوالين التفاحة.
  // ده مش عرض الشعار اللي بيبان، فمتستخدموش كعرض في الشاشة.
  static double get logoImageBoxWidth => 176.r;
  static double get logoImageBoxHeight => 176.r;

  /// عرض الشعار اللي بيبان فعليًا، كما اتظبط في المشروع.
  static double get visibleLogoWidth => 112.w;

  // الشعار الصغير في ركن شاشة إضافة صورة.
  static double get cornerLogoWidth => 100.r;
  static double get cornerLogoHeight => 100.r;
  static double get cornerLogoLeftInset => 8.w;

  // العرض اللي السلة بتظهر بيه فعليًا في شاشة البدء
  // (أصغر من صندوق التصميم، زي ما كانت قبل قصّ
  // الفراغ الشفاف من الصورة).
  static double get welcomeBasketDisplayWidth => 360.w;

  // نسبة ارتفاع السلة لعرضها في التصميم (327 على 360).
  // الارتفاع بيتحسب من العرض مش من طول الشاشة، فالنسبة
  // تفضل ثابتة على الشاشات القصيرة والصورة ما تتضغطش.
  static const welcomeBasketAspectRatio = 327 / 360;
  static double get welcomeBasketDisplayHeight =>
      welcomeBasketDisplayWidth * welcomeBasketAspectRatio;
  static double get welcomeBasketCoverHeight => 18.w;

  // عروض النص الفرعي تحت العنوان الرئيسي.
  static double get headerSubtitleWidth => 360.w;
  static double get defaultHeaderSubtitleWidth => 260.w;
  static double get getStartedSubtitleWidth => 250.w;

  /// المسافة اللي بتتشال من أقصى عرض عشان النص الفرعي
  /// ما يلزقش في الحواف.
  static double get headerSubtitleSideInset => 16.w;
  static double get headerTitleSubtitleGap => 10.h;

  static double get getStartedButtonWidth => 263.w;
  static double get identifyButtonWidth => 248.w;

  // صورة الفاكهة تحت صندوق إضافة صورة: عرضها عرض الشاشة
  // ناقص حشوة الصفحة من الناحيتين (393 - 24 - 24)،
  // وبتقعد تحت بمسافة pagePaddingHeight من آخر الشاشة.
  static double get addImageIllustrationWidth => 393.w;

  // نسبة ارتفاع صورة الفاكهة اللي تحت لعرضها
  // (أبعاد الصورة نفسها 1560 × 1288)، ومسافة نزولها
  // تحت آخر الشاشة فتتقص من تحت زي التصميم.
  static const addImageFruitAspectRatio = 1288 / 1560;
  static double get addImageFruitBottomOffset => 20.h;

  static double get resultImageHeight => 170.h;

  // مقاسات الأيقونات، عرض وارتفاع لوحدهم عشان كل واحد
  // يتصغّر بنسبة اتجاهه.
  static double get topBarIconWidth => 30.r;
  static double get topBarIconHeight => 30.r;
  static double get placeholderIconWidth => 50.w;
  static double get placeholderIconHeight => 55.h;
  static double get sourceLeadingIconWidth => 24.r;
  static double get sourceLeadingIconHeight => 24.r;
  static double get sourceIconWidth => 42.r;
  static double get sourceIconHeight => 42.r;
  static double get resultIconWidth => 24.r;
  static double get resultIconHeight => 24.r;

  /// أيقونة حذف الصورة في قائمة اختيار المصدر.
  static double get deleteIconSize => 42.r;

  // نافذة الفاكهة غير المدعومة.
  static double get dialogWidth => 330.w;
  static double get dialogMinHeight => 310.h;
  static double get dialogButtonWidth => 299.w;
  static double get dialogPaddingWidth => 20.w;
  static double get dialogTopPadding => 22.h;
  static double get dialogBottomPadding => 20.h;
  static double get dialogImageHeight => 120.h;
  static double get dialogWarningImageWidth => 255.w;
  static double get dialogWarningImageHeight => 150.h;
  static double get dialogMessageTopGap => 8.h;
  static double get dialogButtonTopGap => 22.h;

  /// ضبابية ظل النافذة، قيمة ثابتة مش مقاس تصميم.
  static const dialogShadowBlur = 23.0;

  // قائمة اختيار مصدر الصورة من تحت.
  static double get sheetPaddingWidth => 20.w;
  static double get sheetPaddingHeight => 20.h;
  static double get sheetTopPadding => 18.h;
  static double get sourceCardMaxWidth => 350.w;
  static double get sourceCardBorderWidth => 1.r;
  static double get sourceCardVerticalPadding => 12.h;
  static double get sourceTextGap => 2.h;
  static double get sourceTrailingGap => 8.w;
  static double get sourceArrowWidth => 30.r;
  static double get sourceArrowHeight => 30.r;

  // شاشة البداية. المواضع دي إحداثيات Figma نفسها على
  // شاشة التصميم 393 × 852، وأي تظبيط لمكان أو مقاس
  // الصورة أو كلمة Loading يتعمل من هنا بس.
  static double get splashTopGap => 100.h;
  static double get brandLogoTitleGap => 12.h;
  static double get brandTitleSubtitleGap => 8.h;

  // صندوق صورة الفاكهة: عرضه عرض الشاشة كله، وارتفاعه
  // بيتحسب من عرضه بنسبة التصميم (416 على 393) مش من
  // طول الشاشة، فالنسبة تفضل ثابتة على الشاشات القصيرة.
  // الصورة متثبتة من تحت وبتعدّي آخر الشاشة بمقدار
  // splashImageBottomOverflow فتتقص زي التصميم
  // (Scale: Crop)، وعلى مقاس التصميم أولها عند 513
  // بالظبط زي ما كان (852 - 416 + 77 = 513).
  static double get splashImageWidth => 393.w;
  static const splashImageAspectRatio = 416 / 393;
  static double get splashImageHeight =>
      splashImageWidth * splashImageAspectRatio;
  static double get splashImageBottomOverflow => 77.h;
  static double get splashImageBottomPadding => 80.h;
  static double get splashImageLeft => 2.w;

  // كلمة Loading... قاعدة فوق الصورة على طول:
  // آخرها عند 513 وهو أول الصورة بالظبط على مقاس
  // التصميم، بس على الشاشات القصيرة ما تنفعش تطلع
  // فوق لحد ما تدخل على العنوان، فليها حد أدنى
  // لموضعها تحت العنوان الفرعي بمسافة آمنة.
  static double get splashLoadingWidth => 97.w;
  static double get splashLoadingHeight => 25.h;
  static double get splashLoadingTop => 488.h;
  static double get splashLoadingLeft => 150.w;
  static double get splashTitleHeight => 52.h;
  static double get splashSubtitleHeight => 21.6.h;
  static double get splashLoadingSafeGapBelowSubtitle => 24.h;
  static double get splashLoadingMinTop =>
      splashTopGap +
      logoImageBoxHeight +
      brandLogoTitleGap +
      splashTitleHeight +
      brandTitleSubtitleGap +
      splashSubtitleHeight +
      splashLoadingSafeGapBelowSubtitle;

  // ورقة الشجر جنب FruitLens (Vector 29)
  static double get splashLeafTop => 280.h;
  static double get splashLeafLeft => 320.w;
  static double get splashLeafWidth => 34.34.w;
  static double get splashLeafHeight => 30.61.w;
  static const splashLeafRotation = 0.0;

  // شاشة البدء.
  static double get getStartedTopGap => 58.h;
  static double get getStartedBasketTopGap => 23.h;
  static double get getStartedBasketTopPadding => 6.h;
  static double get getStartedButtonBottomPadding => 42.h;
  static double get buttonIconGap => 18.w;
  static double get buttonArrowWidth => 20.r;
  static double get buttonArrowHeight => 16.r;

  // شاشة إضافة صورة.
  static double get headerBoxGap => 28.h;
  static double get identifyButtonTopGap => 10.h;
  static double get identifyButtonIconGap => 10.w;
  static double get identifyArrowWidth => 18.r;
  static double get identifyArrowHeight => 18.r;
  static double get illustrationTopGapWithImage => 8.h;

  // صندوق اختيار الصورة من جوه.
  static double get loadingIndicatorWidth => 28.r;
  static double get loadingIndicatorHeight => 28.r;
  static double get loadingStrokeWidth => 2.6.r;
  static double get pickerEmptyVerticalPadding => 12.h;
  static double get placeholderButtonGap => 20.h;
  static double get addImageButtonHorizontalPadding => 50.w;
  static double get addImageButtonVerticalPadding => 12.h;
  static double get editButtonTopInset => 8.h;
  static double get editButtonRightInset => 8.w;
  static double get editButtonRadius => 18.r;
  static double get editIconSize => 18.r;

  /// حدود اختيار الصورة من الجهاز، قيم ثابتة
  /// بتتبعت لمكتبة اختيار الصور زي ما هي.
  static const pickedImageMaxWidth = 1600.0;
  static const pickedImageQuality = 85;

  // شاشة النتيجة.
  static double get resultTopPadding => 4.h;
  static double get brokenImageIconSize => 60.r;
  static double get resultNameTopGap => 6.h;
  static double get confidenceTopGap => 10.h;
  static double get confidenceVerticalPadding => 7.h;
  static double get confidenceIconSize => 18.r;
  static double get confidenceIconGap => 4.w;
  static double get resultCardTopGap => 0.h;
  static double get resultCardVerticalPadding => 8.h;

  /// البادينج الموحّد حوالين كارد بيانات النتيجة من كل الجهات.
  /// .r عشان يفضل متناسق في الاتجاهين على أي نسبة شاشة.
  static double get resultCardPadding => 22.r;

  /// حجم أيقونة زر تصنيف صورة أخرى، مربعة فتاخد .r.
  static double get classifyAnotherIconSize => 24.r;
}
