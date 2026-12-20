import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_constants.dart';

class FruitNotFoundDialog extends StatelessWidget {
  const FruitNotFoundDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onOk,
    this.scale = 1.0,
    this.imageAsset,
  });

  final String title;
  final String message;
  final VoidCallback onOk;
  final double scale;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 330 * scale,
      constraints: BoxConstraints(minHeight: 310 * scale),
      padding: EdgeInsets.fromLTRB(
        20 * scale,
        22 * scale,
        20 * scale,
        20 * scale,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28 * scale),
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
            Image.asset(imageAsset!, height: 120 * scale, fit: BoxFit.contain)
          else
            SizedBox(
              width: 330 * scale,
              height: 150 * scale,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppAssets.unsupportedFruitWarning,
                    width: 255 * scale,
                    height: 150 * scale,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          SizedBox(height: 14 * scale),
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
          SizedBox(height: 8 * scale),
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
          SizedBox(height: 22 * scale),
          SizedBox(
            width: 299 * scale,
            height: 42 * scale,
            child: ElevatedButton(
              onPressed: onOk,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF005411),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16 * scale),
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
