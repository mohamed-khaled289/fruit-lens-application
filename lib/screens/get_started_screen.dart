import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/widgets/screen_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // العرض هو عرض الشاشة بسقف ثابت، فمش محتاج
    // قياس قيود الأب.
    final width = math.min(1.sw, AppSpacing.maxContentWidth);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: SizedBox(
            width: width,
            child: Column(
              children: [
                SizedBox(height: AppSpacing.getStartedTopGap),
                Image.asset(
                  AppAssets.fruitLensLogo,
                  filterQuality: FilterQuality.high,
                  height: AppSpacing.logoImageBoxHeight,
                  width: math.min(width, AppSpacing.logoImageBoxWidth),
                ),
                ScreenHeader(
                  subtitle:
                      'Identify any fruit instantly and discover its details',
                  maxWidth: width,
                  subtitleWidth: AppSpacing.getStartedSubtitleWidth,
                ),
                SizedBox(height: AppSpacing.getStartedBasketTopGap),
                // السلة كبيرة زي التصميم ونسبتها ثابتة،
                // وتصغّر كلها بنفس النسبة بس لو المساحة
                // اللي فاضلة أقصر، وتفضل قاعدة تحت.
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final basketWidth = math.min(
                        AppSpacing.welcomeBasketDisplayWidth,
                        math.min(
                          constraints.maxWidth,
                          constraints.maxHeight /
                              AppSpacing.welcomeBasketAspectRatio,
                        ),
                      );
                      final basketHeight =
                          basketWidth * AppSpacing.welcomeBasketAspectRatio;
                      return Align(
                        alignment: Alignment.bottomCenter,
                        child: SizedBox(
                          width: basketWidth,
                          height: basketHeight,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                AppAssets.welcomeFruitBasket,
                                fit: BoxFit.contain,
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                height:
                                    AppSpacing.welcomeBasketCoverHeight *
                                    basketWidth /
                                    AppSpacing.welcomeBasketDisplayWidth,
                                child: ColoredBox(
                                  color: AppColors.white.withValues(
                                    alpha: 0.95,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: AppSpacing.pagePaddingHeight,
                    bottom: AppSpacing.getStartedButtonBottomPadding,
                  ),
                  child: SizedBox(
                    width: math.min(
                      AppSpacing.getStartedButtonWidth,
                      width - AppSpacing.pagePaddingWidth * 2,
                    ),
                    height: AppSpacing.primaryButtonHeight,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.addImage);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonGreen,
                        foregroundColor: AppColors.onPrimary,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.buttonRadius,
                          ),
                        ),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Get started', style: AppTextStyles.button()),
                            SizedBox(width: AppSpacing.buttonIconGap),
                            SvgPicture.asset(
                              AppIcons.arrowRight,
                              width: AppSpacing.buttonArrowWidth,
                              height: AppSpacing.buttonArrowHeight,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
