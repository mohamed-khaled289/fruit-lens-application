import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/brand_screen_content.dart';
import 'package:flutter_application_1/widgets/brand_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _content = BrandScreenmodel(
    logoAsset: AppAssets.fruitLensLogo,
    title: 'FruitLens',
    accentWord: 'Lens',
    subtitle: 'Smart Fruit Recognition',
    imageAsset: AppAssets.splashMixedFruits,
  );

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppDurations.splashDelay, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.getStarted);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = math.min(
            constraints.maxWidth,
            AppSpacing.maxContentWidth,
          );

          // المواضع والمقاسات كلها من AppSpacing على إحداثيات
          // التصميم (393 × 852): الصورة صندوقها بيعدّي آخر
          // الشاشة من تحت وبيتقص، زي ما هو في Figma بالظبط،
          // وكلمة Loading قاعدة فوق الصورة على طول.
          // على الشاشات القصيرة موضع Loading ما يقلش عن
          // حد آمن تحت العنوان الفرعي، والصورة تصغّر بنفس
          // نسبتها على قد المساحة اللي تحتها بدل ما تزحف
          // فوقها. أي تظبيط بعد كده من ملف المسافات بس.
          final loadingTop = math.max(
            constraints.maxHeight -
                AppSpacing.splashImageHeight +
                AppSpacing.splashImageBottomOverflow -
                AppSpacing.splashLoadingHeight,
            AppSpacing.splashLoadingMinTop,
          );
          final imageScale = math.min(
            1.0,
            math.max(
              0.0,
              (constraints.maxHeight -
                      loadingTop -
                      AppSpacing.splashLoadingHeight) /
                  (AppSpacing.splashImageHeight -
                      AppSpacing.splashImageBottomOverflow),
            ),
          );
          final imageWidth = AppSpacing.splashImageWidth * imageScale;
          final imageHeight = AppSpacing.splashImageHeight * imageScale;
          return Center(
            child: SizedBox(
              width: width,
              height: constraints.maxHeight,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  // الصورة متثبتة من تحت، فتفضل لازقة في آخر
                  // الشاشة ومتقصّة من تحت على أي طول شاشة.
                  Positioned(
                    bottom:
                        -AppSpacing.splashImageBottomOverflow * imageScale,
                    left:
                        (width - imageWidth) / 2 +
                        AppSpacing.splashImageLeft * imageScale,
                    width: imageWidth,
                    height: imageHeight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom:
                            AppSpacing.splashImageBottomPadding * imageScale,
                      ),
                      child: Image.asset(
                        _content.imageAsset,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(height: AppSpacing.splashTopGap),
                      BrandHeader(
                        content: _content,
                        width: width,
                        titleLeaf: Transform.rotate(
                          angle: AppSpacing.splashLeafRotation,
                          child: SvgPicture.asset(
                            AppIcons.splashTitleLeaf,
                            width: AppSpacing.splashLeafWidth,
                            height: AppSpacing.splashLeafWidth * 30.61 / 34.34,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // آخر كلمة Loading عند أول الصورة بالظبط
                  // على مقاس التصميم، وعلى الشاشات القصيرة
                  // تفضل تحت العنوان الفرعي بمسافة آمنة
                  // والصورة تصغّر تحتها.
                  Positioned(
                    top: loadingTop,
                    left: AppSpacing.splashLoadingLeft,
                    width: AppSpacing.splashLoadingWidth,
                    height: AppSpacing.splashLoadingHeight,
                    child: Center(
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [AppColors.darkGreen, AppColors.splashFade],
                          stops: [0.4, 1],
                        ).createShader(bounds),
                        child: Text(
                          'Loading...',
                          style: AppTextStyles.loading(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
