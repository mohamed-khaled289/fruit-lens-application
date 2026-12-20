import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_assets.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/core/app/app_routes.dart';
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
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(constraints.maxWidth, 520.0);

              return Center(
                child: SizedBox(
                  width: width,
                  child: Column(
                    children: [
                      SizedBox(height: 58.h),
                      SvgPicture.asset(
                        AppAssets.fruitLensLogo,
                        height: 176.h,
                        width: math.min(width, 176.w),
                      ),
                      ScreenHeader(
                        subtitle:
                            'Identify any fruit instantly and discover its details',
                        maxWidth: width,
                        subtitleWidth: 250,
                      ),
                      SizedBox(height: 28.h),
                      Expanded(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 12),
                            child: Image.asset(
                              AppAssets.welcomeFruitBasket,
                              fit: BoxFit.contain,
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
                          width: math.min(263.w, width - 48.w),
                          height: 56.h,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.addImage);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonGreen,
                              foregroundColor: Colors.white,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Get started',
                                    style: TextStyle(
                                      fontFamily: AppFonts.primary,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 18.w),
                                  Icon(Icons.arrow_forward, size: 22.r),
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
