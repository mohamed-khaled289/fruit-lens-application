import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';

/// Displays the "Smart Fruit Recognition" title and a subtitle below it.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.subtitle,
    required this.maxWidth,
    this.subtitleWidth,
  });

  final String subtitle;
  final double maxWidth;

  /// عرض النص الفرعي جاهز بالتظبيط من AppSpacing،
  /// ولو ما اتبعتش بيبقى العرض الافتراضي من الكور.
  final double? subtitleWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
style: AppTextStyles.headline(),
            children: [
              TextSpan(text: 'Smart '),
              TextSpan(
                text: 'Fruit\n',
                style: AppTextStyles.accentWord(),
              ),
              TextSpan(text: 'Recognition'),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: AppSpacing.headerTitleSubtitleGap),
        SizedBox(
          width: math.min(
            subtitleWidth ?? AppSpacing.defaultHeaderSubtitleWidth,
            maxWidth - AppSpacing.headerSubtitleSideInset,
          ),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
style: AppTextStyles.subtitle(),
          ),
        ),
      ],
    );
  }
}
