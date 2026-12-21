import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/brand_screen_content.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({
    required this.content,
    required this.width,
    super.key,
  });

  final BrandScreenmodel content;
  final double width;

  @override
  Widget build(BuildContext context) {
final titleStyle = AppTextStyles.splashTitle();
    final accent = content.accentWord;
    var accentStart = -1;
    if (accent != null && accent.isNotEmpty) {
      accentStart = content.title.indexOf(accent);
    }

    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            content.logoAsset,
            width: math.min(width, AppSpacing.logoImageBoxWidth),
          ),
          SizedBox(height: AppSpacing.brandLogoTitleGap),
          if (accent == null || accentStart < 0)
            Text(content.title, style: titleStyle, textAlign: TextAlign.center)
          else
            Text.rich(
              TextSpan(
                style: titleStyle,
                children: [
                  TextSpan(text: content.title.substring(0, accentStart)),
                  TextSpan(
                    text: accent,
                    style: AppTextStyles.accentWord(),
                  ),
                  TextSpan(
                    text: content.title.substring(accentStart + accent.length),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          SizedBox(height: AppSpacing.brandTitleSubtitleGap),
          SizedBox(
            width: width,
            child: Text(
              content.subtitle,
              textAlign: TextAlign.center,
style: AppTextStyles.splashSubtitle(),
            ),
          ),
        ],
      ),
    );
  }
}
