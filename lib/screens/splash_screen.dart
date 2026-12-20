import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_assets.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_durations.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/core/app/app_routes.dart';
import 'package:flutter_application_1/models/brand_screen_content.dart';
import 'package:flutter_application_1/widgets/brand_header.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _content = BrandScreenmodel(
    logoAsset: AppAssets.fruitLensLogo,
    title: 'FruitLens',
    accentWord: 'Lens',
    subtitle: 'Smart Fruit Recognition',
    imageAsset: AppAssets.splashFruitArrangement,
  );

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppDurations.splashDelay, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.getStarted);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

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
              final height = constraints.maxHeight;
              final scale = math
                  .min(width / 393, height / 852)
                  .clamp(0.55, 1.4)
                  .toDouble();

              return Center(
                child: SizedBox(
                  width: width,
                  child: Column(
                    children: [
                      SizedBox(height: 100 * scale),
                      BrandHeader(
                        content: _content,
                        width: width,
                        scale: scale,
                      ),
                      SizedBox(height: 120 * scale),
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            AppColors.darkGreen,
                            AppColors.darkGreen,
                            AppColors.splashFade,
                            AppColors.splashFade,
                          ],
                          stops: [0.0, 0.4, 0.6, 1.0],
                        ).createShader(bounds),
                        child: Text(
                          'Loading...',
                          style: TextStyle(
                            fontFamily: AppFonts.display,
                            fontSize: 20 * scale,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Trim extra white margin in the 1024x1024 image without cropping fruits.
                      ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: height * 0.30),
                        child: FittedBox(
                          fit: BoxFit.contain,
                          alignment: Alignment.bottomCenter,
                          child: ClipRect(
                            child: Align(
                              alignment: const Alignment(0, 0.05),
                              heightFactor: 0.56,
                              child: SizedBox(
                                width: width,
                                height: width,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 90),
                                  child: Image.asset(
                                    _content.imageAsset,
                                    fit: BoxFit.contain,
                                  ),
                                ),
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
