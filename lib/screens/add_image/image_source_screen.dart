import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_application_1/widgets/source_option_card.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// شاشة خيارات اختيار الصورة اللي بتظهر من تحت (bottom sheet):
/// اختيار من المعرض، أو تصوير بالكاميرا، أو حذف الصورة الحالية.
class ImageSourceScreen extends StatelessWidget {
  const ImageSourceScreen({super.key, required this.options});

  final List<SourceCardModel> options;

  /// بيفتح شاشة الخيارات من تحت، وكل خيار بيقفلها الأول
  /// وبعدين ينفّذ اللي اتبعت له.
  static Future<void> show(
    BuildContext context, {
    required VoidCallback onChooseGallery,
    required VoidCallback onTakePhoto,
    VoidCallback? onRemoveImage,
    SourceCardModel? galleryCardModel,
    SourceCardModel? cameraCardModel,
    SourceCardModel? removeCardModel,
  }) {
    final options = <SourceCardModel>[];

    if (galleryCardModel != null) {
      options.add(galleryCardModel);
    } else {
      options.add(
        SourceCardModel(
          leading: Image.asset(
            AppIcons.imagePlaceholder,
            width: AppSpacing.sourceLeadingIconWidth,
            height: AppSpacing.sourceLeadingIconHeight,
            fit: BoxFit.contain,
          ),
          title: 'Choose from Gallery',
          subtitle: 'Select an image from your gallery',
          onTap: () {
            Navigator.pop(context);
            onChooseGallery();
          },
        ),
      );
    }

    if (cameraCardModel != null) {
      options.add(cameraCardModel);
    } else {
      options.add(
        SourceCardModel(
          leading: SvgPicture.asset(
            AppIcons.camera,
            width: AppSpacing.sourceLeadingIconWidth,
            height: AppSpacing.sourceLeadingIconHeight,
            fit: BoxFit.contain,
          ),
          title: 'Take a Photo',
          subtitle: 'Use your camera to take a photo',
          onTap: () {
            Navigator.pop(context);
            onTakePhoto();
          },
        ),
      );
    }

    if (onRemoveImage != null) {
      if (removeCardModel != null) {
        options.add(removeCardModel);
      } else {
        options.add(
          SourceCardModel(
            leading: Icon(
              size: AppSpacing.deleteIconSize,
              AppIcons.delete,
              color: AppColors.error,
            ),
            title: 'Remove Image',
            subtitle: 'Clear the selected photo',
            borderColor: AppColors.errorBorder,
            textColor: AppColors.error,
            onTap: () {
              Navigator.pop(context);
              onRemoveImage();
            },
          ),
        );
      }
    }

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.sheetRadius),
        ),
      ),
      builder: (_) => ImageSourceScreen(options: options),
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
