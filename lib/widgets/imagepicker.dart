import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/app/app_assets.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/models/source_card_model.dart';
import 'package:flutter_application_1/widgets/image_source_sheet.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

/// A box that lets the user pick a fruit image from Gallery or Camera,
/// preview the selected image, edit it, or remove it.
class FruitImagePickerBox extends StatefulWidget {
  const FruitImagePickerBox({
    super.key,
    required this.onImageSelected,
    this.initialImage,
    this.width = 310,
    this.height = 190,
    this.borderRadius = 16,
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
    final screenWidth = MediaQuery.sizeOf(context).width;
    final sheetScale = (screenWidth / 393.0).clamp(0.82, 1.18);

    final options = <SourceCardModel>[];

    if (widget.galleryCardModel != null) {
      options.add(widget.galleryCardModel!);
    } else {
      options.add(
        SourceCardModel(
          leading: SvgPicture.asset(
            AppAssets.galleryIcon,
            // width: 24 * sheetScale,
            // height: 24 * sheetScale,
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
            AppAssets.cameraIcon,
            width: 24 * sheetScale,
            height: 24 * sheetScale,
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
            leading: const Icon(
              size: 42,
              Icons.delete_outline,
              color: Colors.red,
            ),
            title: 'Remove Image',
            subtitle: 'Clear the selected photo',
            borderColor: Colors.red.shade200,
            textColor: Colors.red,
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
        var maxWidth = MediaQuery.sizeOf(context).width;
        if (constraints.hasBoundedWidth && constraints.maxWidth.isFinite) {
          maxWidth = constraints.maxWidth;
        }

        final boxWidth = math.min(widget.width, maxWidth);
        final scale = (boxWidth / 310.0).clamp(0.75, 1.25);

        VoidCallback? onBoxTap;
        if (!_isLoading) {
          onBoxTap = _showSourceSheet;
        }

        var boxColor = AppColors.pickerBackground;
        if (_selectedImage != null) {
          boxColor = Colors.white;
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
                width: (1.0 * scale).clamp(1.0, 1.5),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: _buildContent(scale),
          ),
        );
      },
    );
  }

  Widget _buildContent(double scale) {
    if (_isLoading || (_selectedImage != null && _imageBytes == null)) {
      return Center(
        child: SizedBox(
          width: (28 * scale).clamp(20.0, 36.0),
          height: (28 * scale).clamp(20.0, 36.0),
          child: CircularProgressIndicator(
            strokeWidth: (2.6 * scale).clamp(2.0, 4.0),
            color: widget.accentColor,
          ),
        ),
      );
    }

    if (_selectedImage == null) {
      return _buildEmptyState(scale);
    }

    return _buildImagePreview(scale);
  }

  Widget _buildEmptyState(double scale) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16 * scale,
        vertical: 12 * scale,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppAssets.galleryIcon,
            width: (46 * scale).clamp(32.0, 54.0),
            height: (46 * scale).clamp(32.0, 54.0),
            fit: BoxFit.contain,
          ),
          SizedBox(height: 20 * scale),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 50 * scale,
              vertical: 12 * scale,
            ),
            decoration: BoxDecoration(
              color: AppColors.buttonGreen,
              borderRadius: BorderRadius.circular(12 * scale),
            ),
            child: Text(
              widget.buttonText,
              style: TextStyle(
                color: Colors.white,
                fontFamily: AppFonts.primary,
                fontSize: (16.5 * scale).clamp(13.0, 18.0),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview(double scale) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.memory(_imageBytes!, fit: BoxFit.contain),
        Positioned(
          top: 8 * scale,
          right: 8 * scale,
          child: CircleAvatar(
            radius: (18 * scale).clamp(14.0, 24.0),
            backgroundColor: Colors.black54,
            child: IconButton(
              padding: EdgeInsets.zero,
              iconSize: (18 * scale).clamp(14.0, 24.0),
              icon: const Icon(Icons.edit, color: Colors.white),
              onPressed: _showSourceSheet,
            ),
          ),
        ),
      ],
    );
  }
}
