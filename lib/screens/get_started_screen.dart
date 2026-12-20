import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_constants.dart';
import 'package:flutter_application_1/screens/addimagescreen.dart';
import 'package:flutter_application_1/widgets/screen_header.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(constraints.maxWidth, 520.0);
              final scale = math
                  .min(width / 393, constraints.maxHeight / 852)
                  .clamp(0.55, 1.4)
                  .toDouble();

              return Center(
                child: SizedBox(
                  width: width,
                  child: Column(
                    children: [
                      SizedBox(height: 58 * scale),
                      SvgPicture.asset(
                        AppAssets.fruitLensLogo,
                        height: 176 * scale,
                        width: math.min(width, 176 * scale),
                      ),
                      ScreenHeader(
                        subtitle:
                            'Identify any fruit instantly and discover its details',
                        maxWidth: width,
                        scale: scale,
                        subtitleWidth: 250,
                      ),
                      SizedBox(height: 28 * scale),
                      Expanded(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 12),
                            child: Image.asset(
                              AppAssets.welcomeFruitBasket,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 24 * scale,
                          bottom: 42 * scale,
                        ),
                        child: SizedBox(
                          width: math.min(263 * scale, width - 48 * scale),
                          height: 56 * scale,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const AddImageScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonGreen,
                              foregroundColor: Colors.white,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12 * scale),
                              ),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Get started',
                                    style: TextStyle(
                                      fontFamily: AppFonts.primary,
                                      fontSize: 20 * scale,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 18 * scale),
                                  Icon(Icons.arrow_forward, size: 22 * scale),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
