import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_application_1/widgets/source_option_card.dart';

/// Reusable modal bottom sheet that displays a list of [SourceCardModel] options.
class ImageSourceSheet extends StatelessWidget {
  const ImageSourceSheet({super.key, required this.options});

  final List<SourceCardModel> options;

  /// Opens the modal bottom sheet with the given [options].
  static Future<void> show(
    BuildContext context, {
    required List<SourceCardModel> options,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.sheetRadius),
        ),
      ),
      builder: (_) => ImageSourceSheet(options: options),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.sheetPaddingWidth,
          AppSpacing.sheetTopPadding,
          AppSpacing.sheetPaddingWidth,
          AppSpacing.sheetPaddingHeight,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < options.length; i++) ...[
              if (i > 0) SizedBox(height: AppSpacing.iconTextGapHeight),
              SourceOptionCard(model: options[i]),
            ],
          ],
        ),
      ),
    );
  }
}
