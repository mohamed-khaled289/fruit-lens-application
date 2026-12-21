import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ResultAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 24.r,
          color: AppColors.darkGreen,
        ),
      ),

      title: Text.rich(
        TextSpan(
          style: AppTextStyles.topBarTitle(),
          children: [
            TextSpan(text: 'Fruit'),
            TextSpan(text: 'Lens', style: AppTextStyles.accentWord()),
          ],
        ),
      ),
    );
  }
}
