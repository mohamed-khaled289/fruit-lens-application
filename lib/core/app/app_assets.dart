/// مسارات الصور والأيقونات.
///
/// الصور الواقعية في assets/images بصيغة PNG، بمقاس حوالي
/// 3 أضعاف مقاس عرضها في التصميم عشان تبان حادة على
/// الشاشات العالية الدقة من غير ما تكبّر حجم التطبيق.
/// الشعار وكل الأيقونات في assets/icons بصيغة SVG،
/// ودي بتكبر وتصغر من غير ما جودتها تقل أبدًا،
/// وبتتعرض بحزمة flutter_svg.
abstract final class AppAssets {
  // الصور الواقعية
  static const splashFruitArrangement =
      'assets/images/splash_fruit_arrangement.png';

  /// صورة الفاكهة المشكّلة لشاشة البداية، مأخوذة من التصميم
  /// نفسه بجودتها الأصلية.
  static const splashMixedFruits = 'assets/images/splash_mixed_fruits.png';
  static const welcomeFruitBasket = 'assets/images/welcome_fruit_basket.png';
  static const addImageFruitArrangement =
      'assets/images/add_image_fruit_arrangement.png';

  /// صورة التفاحة في شاشة النتيجة داخل التصميم.
  /// دي عيّنة للعرض، مش صورة ثابتة لازم تظهر لكل نتيجة.
  static const resultAppleSample = 'assets/images/result_apple_sample.png';

  static const unsupportedFruitWarning =
      'assets/images/unsupported_fruit_warning.png';

  /// صورة الفاكهة في شاشة النتيجة، بتتبني من اسم الفاكهة.
  static String fruitImage(String fruitName) =>
      'assets/images/${fruitName.toLowerCase()}.png';

  // الشعار والأيقونات المتجهة
  static const fruitLensLogo = 'assets/icons/fruitlens_logo.svg';
  static const cameraIcon = 'assets/icons/camera_icon.svg';
  static const galleryIcon = 'assets/icons/gallery_icon.svg';
  static const arrowRightIcon = 'assets/icons/arrow_right_icon.svg';
  static const arrowBackIcon = 'assets/icons/arrow_back_icon.svg';
  static const reclassifyIcon = 'assets/icons/reclassify_icon.svg';
  static const imagePlaceholderIcon =
      'assets/icons/image_placeholder_icon.svg';
  static const caloriesIcon = 'assets/icons/calories_icon.svg';
  static const originIcon = 'assets/icons/origin_icon.svg';
  static const colorIcon = 'assets/icons/color_icon.svg';
  static const seasonIcon = 'assets/icons/season_icon.svg';
  static const tasteIcon = 'assets/icons/taste_icon.svg';
  static const storageIcon = 'assets/icons/storage_icon.svg';

  // أسماء قديمة من المشروع الحالي، بتشاور على المسارات الجديدة.
  // اتسابت عشان نقل الثوابت ما يكسرش الشاشات، وتتشال بعد تحديثها.
  // ملحوظة: الشعار والأيقونتان بقوا SVG، فالشاشات اللي كانت
  // بتعرضهم كصور لازم تتعرض بحزمة flutter_svg بدل Image.asset.
  @Deprecated('Use fruitLensLogo instead')
  static const fruitLensLogo3x = fruitLensLogo;
  @Deprecated('Use splashFruitArrangement instead')
  static const splashFruitArrangement3x = splashFruitArrangement;
  @Deprecated('Use welcomeFruitBasket instead')
  static const welcomeFruitBasket3x = welcomeFruitBasket;
  @Deprecated('Use addImageFruitArrangement instead')
  static const fruitSelectionIllustration3x = addImageFruitArrangement;
  @Deprecated('Use galleryIcon instead')
  static const galleryPickerIcon3x = galleryIcon;
  @Deprecated('Use cameraIcon instead')
  static const cameraIcon3x = cameraIcon;
}
