import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/widgets/ResultAppBar.dart';
import 'package:flutter_application_1/widgets/showchoosenfrutdata.dart';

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
    final size = MediaQuery.sizeOf(context);
    final s = math
        .min(size.width / 396, size.height / 852)
        .clamp(0.75, 1.4)
        .toDouble();

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: ResultAppBar(s: s),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24 * s, 4 * s, 24 * s, 24 * s),
                child: Column(
                  children: [
                    // صورة الفاكهة
                    SizedBox(
                      width: double.infinity,
                      height: 170 * s,
                      child: Image.memory(
                        imageBytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.image_not_supported,
                          size: 60 * s,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    SizedBox(height: 6 * s),

                    // الاسم
                    Text(
                      result.name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28 * s,
                        fontWeight: FontWeight.w700,
                        color: _dark,
                      ),
                    ),
                    SizedBox(height: 10 * s),

                    // Confidence
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16 * s,
                        vertical: 7 * s,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F5E1),
                        borderRadius: BorderRadius.circular(30 * s),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_box, size: 18 * s, color: _bright),
                          SizedBox(width: 4 * s),
                          Text(
                            'Confidence: ${result.confidence.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14 * s,
                              fontWeight: FontWeight.w600,
                              color: _dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 22 * s),

                    // كارد المعلومات
                    FruitInfoCard(result: result, s: s),
                    SizedBox(height: 24 * s),

                    // زرار الرجوع
                    SizedBox(
                      width: double.infinity,
                      height: 52 * s,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.refresh, size: 22 * s),
                        label: Text(
                          'Classify Another Image',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16 * s,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _dark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14 * s),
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
