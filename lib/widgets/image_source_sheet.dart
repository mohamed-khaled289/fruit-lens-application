import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_application_1/widgets/source_option_card.dart';

/// Reusable modal bottom sheet that displays a list of [SourceCardModel] options.
class ImageSourceSheet extends StatelessWidget {
  const ImageSourceSheet({
    super.key,
    required this.options,
    this.scale = 1.0,
  });

  final List<SourceCardModel> options;
  final double scale;

  /// Opens the modal bottom sheet with the given [options].
  static Future<void> show(
    BuildContext context, {
    required List<SourceCardModel> options,
  }) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final sheetScale = (screenWidth / 393.0).clamp(0.82, 1.18);

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24 * sheetScale),
        ),
      ),
      builder: (_) => ImageSourceSheet(options: options, scale: sheetScale),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < options.length; i++) ...[
              if (i > 0) const SizedBox(height: 14),
              SourceOptionCard(model: options[i], scale: scale),
            ],
          ],
        ),
      ),
    );
  }
}
