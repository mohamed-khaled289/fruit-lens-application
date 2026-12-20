import 'package:flutter/material.dart';

abstract final class AppColors {
  static const darkGreen = Color(0xFF064B1A);
  static const brightGreen = Color(0xFF22A93C);
  static const buttonGreen = Color(0xFF005411);
  static const splashFade = Color(0xFFAFC6B6);

  static const pickerBackground = Color(0xFFFCFCFC);
  static const pickerBorder = Color(0xFFE0E4E0);
  static const cardBackground = Color(0xFFF3F5EB);
  static const cardBorder = Color(0xFFD9D9D9);

  static const subtitleDark = Color(0xFF2B2B2B);
  static const cardSubtitle = Color(0xFF555555);
  static const cardIconDark = Color(0xFF1F1F1F);
}

abstract final class AppAssets {
  static const unsupportedFruitWarning =
      'assets/images/unsupported_fruit_warning.png';
  static const fruitLensLogo = 'assets/icons/fruitlens_logo.svg';
  static const splashFruitArrangement =
      'assets/images/splash_fruit_arrangement.png';
  static const welcomeFruitBasket =
      'assets/images/welcome_fruit_basket.png';
  static const addImageFruitArrangement =
      'assets/images/add_image_fruit_arrangement.png';
  static const galleryIcon = 'assets/icons/gallery_icon.svg';
  static const cameraIcon = 'assets/icons/camera_icon.svg';
}

abstract final class AppFonts {
  static const primary = 'Poppins';
  static const display = 'CormorantGaramond';
}

abstract final class AppDurations {
  static const splashDelay = Duration(seconds: 4);
}
