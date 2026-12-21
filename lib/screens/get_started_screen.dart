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
                    SvgPicture.asset(
                      AppAssets.fruitLensLogo,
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
                    Expanded(
                      child: Center(
                        child: Padding(
padding: EdgeInsets.only(top: AppSpacing.getStartedBasketTopPadding),
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: SizedBox(
                              width: AppSpacing.welcomeBasketDisplayWidth,
                              height: AppSpacing.welcomeBasketDisplayHeight,
                              child: Image.asset(
                                AppAssets.welcomeFruitBasket,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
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
                              borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
Text(
                                  'Get started',
                                  style: AppTextStyles.button(),
                                ),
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
