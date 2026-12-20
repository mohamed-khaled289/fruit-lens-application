import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_constants.dart';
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
      width: 330.w,
      constraints: BoxConstraints(minHeight: 310.h),
      padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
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
              width: 330.w,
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
          SizedBox(height: 14.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF005411),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontStyle: FontStyle.normal,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight(800),
              color: Color(0xFF555555),
            ),
          ),
          SizedBox(height: 22.h),
          SizedBox(
            width: 299.w,
            height: 42.h,
            child: ElevatedButton(
              onPressed: onOk,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF005411),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: const Text(
                'OK',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
