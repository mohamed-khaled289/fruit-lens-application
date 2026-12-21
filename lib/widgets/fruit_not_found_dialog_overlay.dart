import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/screens/add_image/fruit_not_found_screen.dart';

/// طبقة عرض حوار الفاكهة غير المدعومة فوق الشاشة كلها.
class FruitNotFoundDialogOverlay extends StatelessWidget {
  const FruitNotFoundDialogOverlay({
    super.key,
    required this.title,
    required this.message,
    required this.onOk,
  });

  final String title;
  final String message;
  final VoidCallback onOk;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: AppColors.dialogScrim,
        child: Center(
          child: FruitNotFoundScreen(
            title: title,
            message: message,
            onOk: onOk,
          ),
        ),
      ),
    );
  }
}
