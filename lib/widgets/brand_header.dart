import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/models/brand_screen_content.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({
    required this.content,
    required this.width,
    required this.scale,
    this.titleFontSize = 52,
    this.subtitleFontSize = 16,
    this.titleLineHeight = 1,
    this.subtitleWidth,
    super.key,
  });

  final BrandScreenmodel content;
  final double width;
  final double scale;
  final double titleFontSize;
  final double subtitleFontSize;
  final double titleLineHeight;
  final double? subtitleWidth;

  @override
  Widget build(BuildContext context) {
    final titleStyle = TextStyle(
      fontFamily: AppFonts.primary,
      fontSize: titleFontSize * scale,
      fontWeight: FontWeight.w800,
      height: titleLineHeight,
      color: AppColors.darkGreen,
    );
    final accent = content.accentWord;
    var accentStart = -1;
    if (accent != null && accent.isNotEmpty) {
      accentStart = content.title.indexOf(accent);
    }

    var targetSubtitleWidth = width;
    if (subtitleWidth != null) {
      targetSubtitleWidth = math.min(subtitleWidth!, width);
    }

    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            content.logoAsset,
            width: math.min(width, 176 * scale),
          ),
          SizedBox(height: 12 * scale),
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
                    style: const TextStyle(color: AppColors.brightGreen),
                  ),
                  TextSpan(
                    text: content.title.substring(accentStart + accent.length),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          SizedBox(height: 8 * scale),
          SizedBox(
            width: targetSubtitleWidth,
            child: Text(
              content.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.primary,
                fontSize: subtitleFontSize * scale,
                height: 1.35,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
