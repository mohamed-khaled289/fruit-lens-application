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
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(constraints.maxWidth, AppSpacing.maxContentWidth);

              return Center(
                child: SizedBox(
                  width: width,
                  child: Column(
                    children: [
                      SizedBox(height: 58.h),
                      SvgPicture.asset(
                        AppAssets.fruitLensLogo,
                        height: AppSpacing.logoImageBoxSize.h,
                        width: math.min(width, AppSpacing.logoImageBoxSize.w),
                      ),
                      ScreenHeader(
                        subtitle:
                            'Identify any fruit instantly and discover its details',
                        maxWidth: width,
                        subtitleWidth: AppSpacing.getStartedSubtitleWidth,
                      ),
                      SizedBox(height: 28.h),
                      Expanded(
                        child: Center(
                          child: Padding(
padding: EdgeInsets.only(top: 12.h),
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: SizedBox(
                                width: AppSpacing.welcomeBasketWidth.w,
                                height: AppSpacing.welcomeBasketHeight.h,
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
                          top: 24.h,
                          bottom: 42.h,
                        ),
                        child: SizedBox(
                          width: math.min(AppSpacing.getStartedButtonWidth.w, width - 48.w),
                          height: AppSpacing.primaryButtonHeight.h,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.addImage);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonGreen,
                              foregroundColor: AppColors.onPrimary,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppSpacing.buttonRadius.r),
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
                                  SizedBox(width: 18.w),
                                  SvgPicture.asset(AppIcons.arrowRight, width: 22.w, height: 22.h),
                                ],
                              ),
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
        ),
      ),
    );
  }
}
