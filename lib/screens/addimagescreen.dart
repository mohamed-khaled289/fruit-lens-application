import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app/app_assets.dart';
import 'package:flutter_application_1/core/app/app_colors.dart';
import 'package:flutter_application_1/core/app/app_fonts.dart';
import 'package:flutter_application_1/core/app/app_routes.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/sevices/api.dart';
import 'package:flutter_application_1/widgets/FruitNotFoundDialog.dart';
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

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(constraints.maxWidth, 520.0);

              // ثابت دايماً، فالهيدر مايتحركش لما الصورة تتختار
              final contentTop = 100.h;

              return Center(
                child: SizedBox(
                  width: width,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        left: 8.w,
                        child: SizedBox(
                          width: 100.w,
                          height: 100.h,
                          child: SvgPicture.asset(
                            AppAssets.fruitLensLogo,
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
                              subtitleWidth: 360,
                            ),
                            // المسافة بين الـ subtitle والصندوق (غيّر الرقم زي ما تحب)
                            SizedBox(height: (hasImage ? 14 : 28).h),
                            FruitImagePickerBox(
                              initialImage: _selectedFruitImage,
                              width: math.min(320.w, width - 36.w),
                              height: 195.h,
                              borderRadius: 16.r,
                              onImageSelected: (file) {
                                setState(() {
                                  _selectedFruitImage = file;
                                  _showNotFoundDialog = false;
                                });
                              },
                            ),
                            if (hasImage) ...[
                              SizedBox(height: 10.h),
                              SizedBox(
                                width: math.min(
                                  248.w,
                                  width - 48.w,
                                ),
                                height: 48.h,
                                child: ElevatedButton(
                                  onPressed: _isLoading
                                      ? null
                                      : _onIdentifyPressed,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.buttonGreen,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        12.r,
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
                                        style: TextStyle(
                                          fontFamily: AppFonts.primary,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Icon(
                                        Icons.arrow_forward,
                                        size: 18.r,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                            // الصورة اللي تحت: بتاخد المساحة الباقية وبتظهر كاملة
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: (hasImage ? 8 : 0).h,
                                  bottom: 8.h,
                                ),
                                child: SizedBox.expand(
                                  child: Image.asset(
                                    AppAssets.addImageFruitArrangement,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.bottomCenter,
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
                            color: Colors.black.withValues(alpha: 0.35),
                            child: Center(
                              child: FruitNotFoundDialog(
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
              );
            },
          ),
        ),
      ),
    );
  }
}
