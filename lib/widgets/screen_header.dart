import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Displays the "Smart Fruit Recognition" title and a subtitle below it.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.subtitle,
    required this.maxWidth,
    this.subtitleWidth = 26,
  });

  final String subtitle;
  final double maxWidth;
  final double subtitleWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
            style: TextStyle(
              fontFamily: AppFonts.primary,
              fontSize: 42.sp,
              fontWeight: FontWeight.w900,
              height: 1.14,
              color: AppColors.darkGreen,
            ),
            children: const [
              TextSpan(text: 'Smart '),
              TextSpan(
                text: 'Fruit\n',
                style: TextStyle(color: AppColors.brightGreen),
              ),
              TextSpan(text: 'Recognition'),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),
        SizedBox(
          width: math.min(subtitleWidth.w, maxWidth - 16.w),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight(400),
              fontFamily: AppFonts.primary,
              fontSize: 18.sp,
              height: 1.3,
              color: Colors.black,
              // color: AppColors.subtitleDark,
            ),
          ),
        ),
      ],
    );
  }
}
