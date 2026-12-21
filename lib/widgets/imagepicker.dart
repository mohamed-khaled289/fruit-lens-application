import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/core.dart';

import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_application_1/widgets/image_source_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

/// A box that lets the user pick a fruit image from Gallery or Camera,
/// preview the selected image, edit it, or remove it.
class FruitImagePickerBox extends StatefulWidget {
  const FruitImagePickerBox({
    super.key,
    required this.onImageSelected,
    this.initialImage,
    this.width = AppSpacing.dashedBoxWidth,
    this.height = AppSpacing.dashedBoxHeight,
    this.borderRadius = AppSpacing.cardRadius,
    this.borderColor = AppColors.pickerBorder,
    this.accentColor = AppColors.buttonGreen,
    this.buttonText = 'Add an Image',
    this.maxWidth = 1600,
    this.imageQuality = 85,
    this.galleryCardModel,
    this.cameraCardModel,
    this.removeCardModel,
  });

  final ValueChanged<XFile?> onImageSelected;
  final XFile? initialImage;
  final double width;
  final double height;
  final double borderRadius;
  final Color borderColor;
  final Color accentColor;
  final String buttonText;
  final double maxWidth;
  final int imageQuality;

  /// Optional custom cards to override the default Gallery / Camera / Remove options.
  final SourceCardModel? galleryCardModel;
  final SourceCardModel? cameraCardModel;
  final SourceCardModel? removeCardModel;

  @override
  State<FruitImagePickerBox> createState() => _FruitImagePickerBoxState();
}

class _FruitImagePickerBoxState extends State<FruitImagePickerBox> {
  final ImagePicker _picker = ImagePicker();

  XFile? _selectedImage;
  Uint8List? _imageBytes;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadInitialImage(widget.initialImage);
  }

  @override
  void didUpdateWidget(covariant FruitImagePickerBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialImage?.path != widget.initialImage?.path) {
      _loadInitialImage(widget.initialImage);
    }
  }

  Future<void> _loadInitialImage(XFile? file) async {
    _selectedImage = file;
    if (file == null) {
      if (mounted) {
        setState(() => _imageBytes = null);
      } else {
        _imageBytes = null;
      }
      return;
    }

    final bytes = await file.readAsBytes();
    if (!mounted || _selectedImage?.path != file.path) return;
    setState(() => _imageBytes = bytes);
  }

  Future<void> _pickImage(ImageSource source) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: widget.maxWidth,
        imageQuality: widget.imageQuality,
      );
      if (!mounted || picked == null) return;

      final bytes = await picked.readAsBytes();
      if (!mounted) return;

      setState(() {
        _selectedImage = picked;
        _imageBytes = bytes;
      });
      widget.onImageSelected(picked);
    } on PlatformException catch (e) {
      if (!mounted) return;
      var details = e.code;
      if (e.message != null) {
        details = e.message!;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open image source: $details')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _removeImage() {
    setState(() {
      _selectedImage = null;
      _imageBytes = null;
    });
    widget.onImageSelected(null);
  }

  void _showSourceSheet() {
    final options = <SourceCardModel>[];

    if (widget.galleryCardModel != null) {
      options.add(widget.galleryCardModel!);
    } else {
      options.add(
        SourceCardModel(
          leading: SvgPicture.asset(
            AppIcons.gallery,
            width: AppSpacing.sourceLeadingIconSize.w,
            height: AppSpacing.sourceLeadingIconSize.h,
            fit: BoxFit.contain,
          ),
          title: 'Choose from Gallery',
          subtitle: 'Select an image from your gallery',
          onTap: () {
            Navigator.pop(context);
            _pickImage(ImageSource.gallery);
          },
        ),
      );
    }

    if (widget.cameraCardModel != null) {
      options.add(widget.cameraCardModel!);
    } else {
      options.add(
        SourceCardModel(
          leading: SvgPicture.asset(
            AppIcons.camera,
            width: AppSpacing.sourceLeadingIconSize.w,
            height: AppSpacing.sourceLeadingIconSize.h,
            fit: BoxFit.contain,
          ),
          title: 'Take a Photo',
          subtitle: 'Use your camera to take a photo',
          onTap: () {
            Navigator.pop(context);
            _pickImage(ImageSource.camera);
          },
        ),
      );
    }

    if (_selectedImage != null) {
      if (widget.removeCardModel != null) {
        options.add(widget.removeCardModel!);
      } else {
        options.add(
          SourceCardModel(
            leading: Icon(
              size: AppSpacing.sourceIconSize.r,
              Icons.delete_outline,
              color: AppColors.error,
            ),
            title: 'Remove Image',
            subtitle: 'Clear the selected photo',
            borderColor: AppColors.errorBorder,
            textColor: AppColors.error,
            onTap: () {
              Navigator.pop(context);
              _removeImage();
            },
          ),
        );
      }
    }

    ImageSourceSheet.show(context, options: options);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var maxWidth = 1.sw;
        if (constraints.hasBoundedWidth && constraints.maxWidth.isFinite) {
          maxWidth = constraints.maxWidth;
        }

        final boxWidth = math.min(widget.width, maxWidth);

        VoidCallback? onBoxTap;
        if (!_isLoading) {
          onBoxTap = _showSourceSheet;
        }

        var boxColor = AppColors.pickerBackground;
        if (_selectedImage != null) {
          boxColor = AppColors.white;
        }

        return GestureDetector(
          onTap: onBoxTap,
          child: Container(
            width: boxWidth,
            height: widget.height,
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: widget.borderColor,
                width: AppSpacing.dashedBorderWidth.r.clamp(1.0, 1.5),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: _buildContent(),
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    if (_isLoading || (_selectedImage != null && _imageBytes == null)) {
      return Center(
        child: SizedBox(
          width: 28.w.clamp(20.0, 36.0),
          height: 28.h.clamp(20.0, 36.0),
          child: CircularProgressIndicator(
            strokeWidth: 2.6.r.clamp(2.0, 4.0),
            color: widget.accentColor,
          ),
        ),
      );
    }

    if (_selectedImage == null) {
      return _buildEmptyState();
    }

    return _buildImagePreview();
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.cardPadding.w,
        vertical: 12.h,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppIcons.imagePlaceholder,
            width: AppSpacing.placeholderIconSize.w.clamp(32.0, 54.0),
            height: AppSpacing.placeholderIconSize.h.clamp(32.0, 54.0),
            fit: BoxFit.contain,
          ),
          SizedBox(height: 20.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.buttonGreen,
              borderRadius: BorderRadius.circular(
                AppSpacing.smallButtonRadius.r,
              ),
            ),
            child: Text(
              widget.buttonText,
              style: AppTextStyles.addImageButton(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.memory(_imageBytes!, fit: BoxFit.contain),
        Positioned(
          top: 8.h,
          right: 8.w,
          child: CircleAvatar(
            radius: 18.r.clamp(14.0, 24.0),
            backgroundColor: AppColors.overlayBlack54,
            child: IconButton(
              padding: EdgeInsets.zero,
              iconSize: 18.r.clamp(14.0, 24.0),
              icon: const Icon(Icons.edit, color: AppColors.white),
              onPressed: _showSourceSheet,
            ),
          ),
        ),
      ],
    );
  }
}
