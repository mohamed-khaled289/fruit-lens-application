import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/widgets/ResultAppBar.dart';
import 'package:flutter_application_1/widgets/showchoosenfrutdata.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    required this.imageBytes,
  });

  final FruitResult result; // النتيجة اللي جاية من الـ API
  final Uint8List imageBytes;

  static const _dark = Color(0xFF005411);
  static const _bright = Color(0xFF22A93C);

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const ResultAppBar(),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24.w, 4.h, 24.w, 24.h),
                child: Column(
                  children: [
                    // صورة الفاكهة
                    SizedBox(
                      width: double.infinity,
                      height: 170.h,
                      child: Image.memory(
                        imageBytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.image_not_supported,
                          size: 60.r,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // الاسم
                    Text(
                      result.name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w700,
                        color: _dark,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    // Confidence
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 7.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F5E1),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_box, size: 18.r, color: _bright),
                          SizedBox(width: 4.w),
                          Text(
                            'Confidence: ${result.confidence.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: _dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 22.h),

                    // كارد المعلومات
                    FruitInfoCard(result: result),
                    SizedBox(height: 24.h),

                    // زرار الرجوع
                    SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.refresh, size: 22.r),
                        label: Text(
                          'Classify Another Image',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _dark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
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
