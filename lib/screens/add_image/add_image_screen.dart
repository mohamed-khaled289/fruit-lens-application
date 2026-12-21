import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/sevices/api.dart';
import 'package:flutter_application_1/screens/add_image/fruit_not_found_screen.dart';
import 'package:flutter_application_1/widgets/imagepicker.dart';
import 'package:flutter_application_1/widgets/screen_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class AddImageScreen extends StatefulWidget {
  const AddImageScreen({super.key});

  @override
  State<AddImageScreen> createState() => _AddImageScreenState();
}

class _AddImageScreenState extends State<AddImageScreen> {
  XFile? _selectedFruitImage;
  bool _isLoading = false;

  bool _showNotFoundDialog = false;
  String _notFoundTitle = 'Fruit Not Found!';
  String _notFoundMessage =
      "This fruit isn't supported yet. We're working on adding more fruits to FruitLens.";

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _onIdentifyPressed() async {
    final image = _selectedFruitImage;
    if (image == null || _isLoading) return;

    setState(() => _isLoading = true);

    try {
      final FruitResult? result = await FruitApi.classify(image);

      if (!mounted) return;

      if (result == null) {
        setState(() {
          _notFoundTitle = 'Fruit Not Found!';
          _notFoundMessage =
              "This fruit isn't supported yet. We're working on adding more fruits to FruitLens.";
          _showNotFoundDialog = true;
        });
        return;
      }

      final imageBytes = await image.readAsBytes();
      if (!mounted) return;

      await Navigator.pushNamed(
        context,
        AppRoutes.result,
        arguments: ResultRouteArguments(result: result, imageBytes: imageBytes),
      );
    } catch (e) {
      if (!mounted) return;
      _showMessage('Could not reach the server. Is it running?');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = _selectedFruitImage != null;

    // العرض هو عرض الشاشة بسقف ثابت، فمش محتاج
    // قياس قيود الأب.
    final width = math.min(1.sw, AppSpacing.maxContentWidth);

    // ثابت دايماً، فالهيدر مايتحركش لما الصورة تتختار
    final contentTop = AppSpacing.cornerLogoHeight;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Center(
              child: SizedBox(
                width: width,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: AppSpacing.cornerLogoLeftInset,
                      child: SizedBox(
                        width: AppSpacing.cornerLogoWidth,
                        height: AppSpacing.cornerLogoHeight,
                        child: Image.asset(
                          AppAssets.fruitLensLogo,
                          filterQuality: FilterQuality.high,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Positioned.fill(
                      top: contentTop,
                      child: Column(
                        children: [
                          ScreenHeader(
                            subtitle:
                                'Add an image to identify the fruit\ninstantly',
                            maxWidth: width,
                            subtitleWidth: AppSpacing.headerSubtitleWidth,
                          ),
                          // المسافة بين الـ subtitle والصندوق (غيّر الرقم زي ما تحب)
                          SizedBox(
                            height: hasImage
                                ? AppSpacing.iconTextGapHeight
                                : AppSpacing.headerBoxGap,
                          ),
                          FruitImagePickerBox(
                            initialImage: _selectedFruitImage,
                            width: math.min(
                              AppSpacing.dashedBoxWidth,
                              width - AppSpacing.dashedBoxSideInset,
                            ),
                            height: AppSpacing.dashedBoxHeight,
                            borderRadius: AppSpacing.cardRadius,
                            onImageSelected: (file) {
                              setState(() {
                                _selectedFruitImage = file;
                                _showNotFoundDialog = false;
                              });
                            },
                          ),
                          if (hasImage) ...[
                            SizedBox(height: AppSpacing.identifyButtonTopGap),
                            SizedBox(
                              width: math.min(
                                AppSpacing.identifyButtonWidth,
                                width - AppSpacing.pagePaddingWidth * 2,
                              ),
                              height: AppSpacing.identifyButtonHeight,
                              child: ElevatedButton(
                                onPressed: _isLoading
                                    ? null
                                    : _onIdentifyPressed,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.buttonGreen,
                                  foregroundColor: AppColors.onPrimary,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.smallButtonRadius,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _isLoading
                                          ? 'Identifying...'
                                          : 'Identify Fruit',
style: AppTextStyles.identifyButton(),
                                    ),
                                    SizedBox(width: AppSpacing.identifyButtonIconGap),
SvgPicture.asset(
                                      AppIcons.arrowRight,
                                      width: AppSpacing.identifyArrowWidth,
                                      height: AppSpacing.identifyArrowHeight,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          // الصورة اللي تحت: عرضها ثابت من التصميم،
                          // وقاعدة تحت بمسافة ثابتة من آخر الشاشة
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: hasImage
                                    ? AppSpacing.illustrationTopGapWithImage
                                    : 0,
                                bottom: AppSpacing.pagePaddingHeight,
                              ),
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Image.asset(
                                  AppAssets.addImageFruitArrangement,
                                  width: AppSpacing.addImageIllustrationWidth,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_showNotFoundDialog)
                      Positioned.fill(
                        child: ColoredBox(
                          color: AppColors.dialogScrim,
                          child: Center(
                            child: FruitNotFoundScreen(
                              title: _notFoundTitle,
                              message: _notFoundMessage,
                              onOk: () =>
                                  setState(() => _showNotFoundDialog = false),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}
