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
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: const ResultAppBar(),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(AppSpacing.pagePadding.w, 4.h, AppSpacing.pagePadding.w, AppSpacing.pagePadding.h),
                child: Column(
                  children: [
                    // صورة الفاكهة
                    SizedBox(
                      width: double.infinity,
                      height: AppSpacing.resultImageHeight.h,
                      child: Image.memory(
                        imageBytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.image_not_supported,
                          size: 60.r,
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // الاسم
                    Text(
                      result.name,
style: AppTextStyles.fruitName(),
                    ),
                    SizedBox(height: 10.h),

                    // Confidence
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.cardPadding.w,
                        vertical: 7.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.confidenceBackground,
                        borderRadius: BorderRadius.circular(AppSpacing.pillRadius.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_box, size: 18.r, color: AppColors.brightGreen),
                          SizedBox(width: 4.w),
                          Text(
                            'Confidence: ${result.confidence.toStringAsFixed(1)}%',
style: AppTextStyles.confidence(),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 22.h),

                    // كارد المعلومات
                    FruitInfoCard(result: result),
                    SizedBox(height: AppSpacing.pagePadding.h),

                    // زرار الرجوع
                    SizedBox(
                      width: double.infinity,
                      height: AppSpacing.classifyButtonHeight.h,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: SvgPicture.asset(AppIcons.reclassify, width: 22.w, height: 22.h),
                        label: Text(
                          'Classify Another Image',
style: AppTextStyles.button(),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.buttonGreen,
                          foregroundColor: AppColors.onPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppSpacing.buttonRadius.r),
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
      ),
    );
  }
}
