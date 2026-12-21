import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';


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
      width: AppSpacing.dialogWidth,
      constraints: BoxConstraints(minHeight: AppSpacing.dialogMinHeight),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.dialogPaddingWidth,
        AppSpacing.dialogTopPadding,
        AppSpacing.dialogPaddingWidth,
        AppSpacing.dialogBottomPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.dialogRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.dialogShadow,
            blurRadius: AppSpacing.dialogShadowBlur,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (imageAsset != null)
            Image.asset(
              imageAsset!,
              height: AppSpacing.dialogImageHeight,
              fit: BoxFit.contain,
            )
          else
            SizedBox(
              width: AppSpacing.dialogWidth,
              height: AppSpacing.dialogWarningImageHeight,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppAssets.unsupportedFruitWarning,
                    width: AppSpacing.dialogWarningImageWidth,
                    height: AppSpacing.dialogWarningImageHeight,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          SizedBox(height: AppSpacing.iconTextGapHeight),
          Text(
            title,
            textAlign: TextAlign.center,
style: AppTextStyles.dialogTitle(),
          ),
          SizedBox(height: AppSpacing.dialogMessageTopGap),
          Text(
            message,
            textAlign: TextAlign.center,
style: AppTextStyles.dialogBody(),
          ),
          SizedBox(height: AppSpacing.dialogButtonTopGap),
          SizedBox(
            width: AppSpacing.dialogButtonWidth,
            height: AppSpacing.dialogButtonHeight,
            child: ElevatedButton(
              onPressed: onOk,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonGreen,
                foregroundColor: AppColors.onPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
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
