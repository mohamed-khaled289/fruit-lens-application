import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
        maxWidth: 350.w,
        minHeight: AppSpacing.sourceCardHeight.h.clamp(62.0, 84.0),
      ),
      child: Material(
        color: AppColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius.r.clamp(12.0, 20.0)),
          side: BorderSide(
            color: model.borderColor,
            width: 1.0.r.clamp(0.8, 1.5),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius.r.clamp(12.0, 20.0)),
          onTap: model.onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.cardPadding.w.clamp(12.0, 22.0),
              vertical: 12.h.clamp(10.0, 18.0),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: AppSpacing.sourceIconSize.w.clamp(24.0, 36.0),
                  height: AppSpacing.sourceIconSize.h.clamp(24.0, 36.0),
                  child: model.leading,
                ),
                SizedBox(width: AppSpacing.iconTextGap.w.clamp(10.0, 18.0)),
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
style: AppTextStyles.sourceTitle().copyWith(
                          fontSize: 18.sp.clamp(13.0, 18.0),
                          color: titleColor,
                        ),
                      ),
                      SizedBox(height: 2.h.clamp(1.0, 4.0)),
                      Text(
                        model.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
style: AppTextStyles.sourceSubtitle().copyWith(
                          fontSize: 16.sp.clamp(10.5, 14.5),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w.clamp(6.0, 12.0)),
SvgPicture.asset(
                  AppIcons.arrowRight,
                  width: 30.w.clamp(18.0, 26.0),
                  height: 30.h.clamp(18.0, 26.0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
