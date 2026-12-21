import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class FruitNotFoundDialog extends StatelessWidget {
  const FruitNotFoundDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onOk,
    this.imageAsset,
  });

  final String title;
  final String message;
  final VoidCallback onOk;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.dialogWidth.w,
      constraints: BoxConstraints(minHeight: AppSpacing.dialogMinHeight.h),
      padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 20.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.dialogRadius.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.dialogShadow,
            blurRadius: 23,
            // offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (imageAsset != null)
            Image.asset(imageAsset!, height: 120.h, fit: BoxFit.contain)
          else
            SizedBox(
              width: AppSpacing.dialogWidth.w,
              height: 150.h,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppAssets.unsupportedFruitWarning,
                    width: 255.w,
                    height: 150.h,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          SizedBox(height: AppSpacing.iconTextGap.h),
          Text(
            title,
            textAlign: TextAlign.center,
style: AppTextStyles.dialogTitle(),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            textAlign: TextAlign.center,
style: AppTextStyles.dialogBody(),
          ),
          SizedBox(height: 22.h),
          SizedBox(
            width: AppSpacing.dialogButtonWidth.w,
            height: AppSpacing.dialogButtonHeight.h,
            child: ElevatedButton(
              onPressed: onOk,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonGreen,
                foregroundColor: AppColors.onPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.buttonRadius.r),
                ),
              ),
child: Text(
                'OK',
                style: AppTextStyles.button(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
