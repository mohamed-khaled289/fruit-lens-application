import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SourceOptionCard extends StatelessWidget {
  const SourceOptionCard({super.key, required this.model});

  final SourceCardModel model;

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
        maxWidth: AppSpacing.sourceCardMaxWidth,
        minHeight: AppSpacing.sourceCardHeight.clamp(62.0, 84.0),
      ),
      child: Material(
        color: AppColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSpacing.buttonRadius.clamp(12.0, 20.0),
          ),
          side: BorderSide(
            color: model.borderColor,
            width: AppSpacing.sourceCardBorderWidth.clamp(0.8, 1.5),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(
            AppSpacing.buttonRadius.clamp(12.0, 20.0),
          ),
          onTap: model.onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.cardPadding.clamp(12.0, 22.0),
              vertical: AppSpacing.sourceCardVerticalPadding.clamp(10.0, 18.0),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: AppSpacing.sourceIconWidth.clamp(24.0, 36.0),
                  height: AppSpacing.sourceIconHeight.clamp(24.0, 36.0),
                  child: model.leading,
                ),
                SizedBox(width: AppSpacing.iconTextGapWidth.clamp(10.0, 18.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        model.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
style: AppTextStyles.sourceTitle().copyWith(color: titleColor),
                      ),
                      SizedBox(height: AppSpacing.sourceTextGap.clamp(1.0, 4.0)),
                      Text(
                        model.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
style: AppTextStyles.sourceSubtitle(),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.sourceTrailingGap.clamp(6.0, 12.0)),
SvgPicture.asset(
                  AppIcons.arrowRight,
                  width: AppSpacing.sourceArrowWidth.clamp(18.0, 26.0),
                  height: AppSpacing.sourceArrowHeight.clamp(18.0, 26.0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
