import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_constants.dart';

class SourceCardModel {
  const SourceCardModel({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.borderColor = AppColors.cardBorder,
    this.textColor,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color borderColor;
  final Color? textColor;
}
