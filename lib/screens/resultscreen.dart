import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/widgets/ResultAppBar.dart';
import 'package:flutter_application_1/widgets/showchoosenfrutdata.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    required this.imageBytes,
  });

  final FruitResult result; // النتيجة اللي جاية من الـ API
  final Uint8List imageBytes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const ResultAppBar(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.pagePaddingWidth,
                AppSpacing.resultTopPadding,
                AppSpacing.pagePaddingWidth,
                AppSpacing.pagePaddingHeight,
              ),
              child: Column(
                children: [
                  // صورة الفاكهة
                  SizedBox(
                    width: double.infinity,
                    height: AppSpacing.resultImageHeight,
                    child: Image.memory(
                      imageBytes,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        AppIcons.brokenImage,
                        size: AppSpacing.brokenImageIconSize,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.resultNameTopGap),

                  // الاسم
                  Text(result.name, style: AppTextStyles.fruitName()),
                  SizedBox(height: AppSpacing.confidenceTopGap),

                  // Confidence
                  Container(
                    height: 42.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.cardPadding,
                      vertical: AppSpacing.confidenceVerticalPadding,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.confidenceBackground,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.pillRadius,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.string(
                          '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="#2FD11F"/>
      <stop offset="1" stop-color="#00A80B"/>
    </linearGradient>
  </defs>
  <rect x="1" y="1" width="22" height="22" rx="5" fill="url(#g)"/>
  <path d="M5.5 12.5 L10 17 L18.5 7.5" fill="none" stroke="#FFFFFF"
        stroke-width="3.6" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''',
                          width: 20.r,
                          height: 20.r,
                        ),
                        // Icon(
                        //   AppIcons.checked,
                        //   size: AppSpacing.confidenceIconSize,
                        //   color: AppColors.brightGreen,
                        // ),
                        // SizedBox(width: AppSpacing.confidenceIconGap),
                        Text(
                          ' Confidence: ${result.confidence.toStringAsFixed(1)}%',
                          style: AppTextStyles.confidence(),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(height: AppSpacing.resultCardTopGap),

                  // كارد المعلومات
                  FruitInfoCard(result: result),
                  SizedBox(height: AppSpacing.pagePaddingHeight),

                  // زرار الرجوع
                  SizedBox(
                    // width: double.infinity,
                    height: AppSpacing.classifyButtonHeight,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: SvgPicture.asset(
                        AppIcons.reclassify,
                        width: AppSpacing.classifyAnotherIconSize,
                        height: AppSpacing.classifyAnotherIconSize,
                        colorFilter: const ColorFilter.mode(
                          AppColors.onPrimary,
                          BlendMode.srcIn,
                        ),
                      ),

                      label: Text(
                        '  Classify Another Image',
                        style: AppTextStyles.button(),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonGreen,
                        foregroundColor: AppColors.onPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.buttonRadius,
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
      ),
    );
  }
}
