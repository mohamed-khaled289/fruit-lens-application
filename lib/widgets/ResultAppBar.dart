import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ResultAppBar({super.key});

  static const dark = Color(0xFF005411);
  static const bright = Color(0xFF22A93C);

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.chevron_left, size: 30.r, color: dark),
      ),
      title: Text.rich(
        TextSpan(
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: dark,
          ),
          children: const [
            TextSpan(text: 'Fruit'),
            TextSpan(
              text: 'Lens',
              style: TextStyle(color: bright),
            ),
          ],
        ),
      ),
    );
  }
}
