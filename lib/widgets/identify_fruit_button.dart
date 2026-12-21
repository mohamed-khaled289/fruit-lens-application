import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// زرار التعرف على الفاكهة والمسافة اللي فوقه، بيظهر بعد اختيار صورة.
class IdentifyFruitButton extends StatelessWidget {
  const IdentifyFruitButton({
    super.key,
    required this.contentWidth,
    required this.isLoading,
    required this.onPressed,
  });

  final double contentWidth;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: AppSpacing.identifyButtonTopGap),
        SizedBox(
          width: math.min(
            AppSpacing.identifyButtonWidth,
            contentWidth - AppSpacing.pagePaddingWidth * 2,
          ),
          height: AppSpacing.identifyButtonHeight,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttonGreen,
              foregroundColor: AppColors.onPrimary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppSpacing.smallButtonRadius,
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isLoading ? 'Identifying...' : 'Identify Fruit',
                  style: AppTextStyles.identifyButton(),
                ),
                SizedBox(
                  width: AppSpacing.identifyButtonIconGap,
                ),
                SvgPicture.asset(
                  AppIcons.arrowRight,
                  width: AppSpacing.identifyArrowWidth,
                  height: AppSpacing.identifyArrowHeight,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
