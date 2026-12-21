import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_svg/flutter_svg.dart';

// وصف الصف الثابت: أيقونة + عنوان + إزاي أجيب القيمة من الـ Model
class _RowSpec {
  const _RowSpec(this.icon, this.label, this.read);

  final String icon;
  final String label;
  final String Function(FruitResult) read;
}

class FruitInfoCard extends StatelessWidget {
  const FruitInfoCard({super.key, required this.result});

  final FruitResult result;

  static final List<_RowSpec> _rows = [
    _RowSpec(AppIcons.calories, 'Calories', (r) => r.calories),
    _RowSpec(AppIcons.origin, 'Origin', (r) => r.origin),
    _RowSpec(AppIcons.season, 'Season', (r) => r.season),
    _RowSpec(AppIcons.color, 'Color', (r) => r.color),
    _RowSpec(AppIcons.taste, 'Taste', (r) => r.taste),
    _RowSpec(AppIcons.storage, 'Storage', (r) => r.storage),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.resultCardPadding),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.cardPadding,
          vertical: AppSpacing.resultCardVerticalPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.resultCardBackground,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: _rows.length,
          itemBuilder: (context, index) {
            final row = _rows[index];
            return SizedBox(
              height: AppSpacing.resultRowHeight,
              child: Row(
                children: [
                  SvgPicture.asset(
                    row.icon,
                    width: AppSpacing.resultIconWidth,
                    height: AppSpacing.resultIconHeight,
                  ),
                  SizedBox(width: AppSpacing.iconTextGapWidth),
                  Expanded(
                    flex: 5,
                    child: Text(row.label, style: AppTextStyles.resultLabel()),
                  ),
                  Expanded(
                    flex: 6,
                    child: Text(
                      row.read(result),
                      style: AppTextStyles.resultValue(),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
