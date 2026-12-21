import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/core.dart';
import 'package:flutter_application_1/screens/add_image/identify_fruit_action.dart';
import 'package:flutter_application_1/widgets/fruit_not_found_dialog_overlay.dart';
import 'package:flutter_application_1/widgets/identify_fruit_button.dart';
import 'package:flutter_application_1/widgets/imagepicker.dart';
import 'package:flutter_application_1/widgets/screen_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

    await IdentifyFruitAction.run(
      image: image,
      isMounted: () => mounted,
      onNotFound: () {
        setState(() {
          _notFoundTitle = 'Fruit Not Found!';
          _notFoundMessage =
              "This fruit isn't supported yet. We're working on adding more fruits to FruitLens.";
          _showNotFoundDialog = true;
        });
      },
      onIdentified: (result, imageBytes) async {
        await Navigator.pushNamed(
          context,
          AppRoutes.result,
          arguments:
              ResultRouteArguments(result: result, imageBytes: imageBytes),
        );
      },
      onError: () =>
          _showMessage('Could not reach the server. Is it running?'),
      onFinished: () {
        if (mounted) setState(() => _isLoading = false);
      },
    );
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
                      if (hasImage)
                        IdentifyFruitButton(
                          contentWidth: width,
                          isLoading: _isLoading,
                          onPressed: _onIdentifyPressed,
                        ),
                      // الصورة اللي تحت: كبيرة زي التصميم
                      // ونسبتها ثابتة، وتصغّر على قد المساحة
                      // اللي فاضلة بس على الشاشات القصيرة،
                      // فتفضل قاعدة تحت من غير ما تزحف على
                      // الصندوق أو الزرار اللي فوقها.
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final imageWidth = math.min(
                              width,
                              (constraints.maxHeight +
                                      AppSpacing.addImageFruitBottomOffset) /
                                  AppSpacing.addImageFruitAspectRatio,
                            );
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child: Transform.translate(
                                offset: Offset(
                                  0,
                                  AppSpacing.addImageFruitBottomOffset,
                                ),
                                child: Image.asset(
                                  AppAssets.addImageFruitArrangement,
                                  width: imageWidth,
                                  height:
                                      imageWidth *
                                      AppSpacing.addImageFruitAspectRatio,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                if (_showNotFoundDialog)
                  FruitNotFoundDialogOverlay(
                    title: _notFoundTitle,
                    message: _notFoundMessage,
                    onOk: () =>
                        setState(() => _showNotFoundDialog = false),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
