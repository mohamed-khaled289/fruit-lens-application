import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/models/source_card_model.dart';

class SourceOptionCard extends StatelessWidget {
  const SourceOptionCard({super.key, required this.model, this.scale = 1.0});

  final SourceCardModel model;
  final double scale;

  @override
  Widget build(BuildContext context) {
    var titleColor = AppColors.darkGreen;
    var iconColor = AppColors.cardIconDark;
    if (model.textColor != null) {
      titleColor = model.textColor!;
      iconColor = model.textColor!;
    }

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: 350 * scale,
        minHeight: (70 * scale).clamp(62.0, 84.0),
      ),
      child: Material(
        color: AppColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular((16 * scale).clamp(12.0, 20.0)),
          side: BorderSide(
            color: model.borderColor,
            width: (1.0 * scale).clamp(0.8, 1.5),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular((16 * scale).clamp(12.0, 20.0)),
          onTap: model.onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: (16 * scale).clamp(12.0, 22.0),
              vertical: (12 * scale).clamp(10.0, 18.0),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: (42 * scale).clamp(24.0, 36.0),
                  height: (42 * scale).clamp(24.0, 36.0),
                  child: model.leading,
                ),
                SizedBox(width: (14 * scale).clamp(10.0, 18.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        model.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          fontSize: (18 * scale).clamp(13.0, 18.0),
                          fontWeight: FontWeight.w600,
                          color: titleColor,
                        ),
                      ),
                      SizedBox(height: (2 * scale).clamp(1.0, 4.0)),
                      Text(
                        model.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight(600),
                          fontFamily: AppFonts.primary,
                          fontSize: (16 * scale).clamp(10.5, 14.5),
                          color: AppColors.cardSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: (8 * scale).clamp(6.0, 12.0)),
                Icon(
                  Icons.arrow_forward,
                  size: (30 * scale).clamp(18.0, 26.0),
                  color: AppColors.buttonGreen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
