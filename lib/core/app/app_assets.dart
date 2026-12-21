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

  // الشعار المتجه (باقي الأيقونات في AppIcons)
  static const fruitLensLogo = 'assets/icons/fruitlens_logo.png';
}
