import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/sevices/api.dart';
import 'package:image_picker/image_picker.dart';

/// منطق التعرف على الفاكهة: بيبعت الصورة للسيرفر ويرجع النتيجة
/// للشاشة عن طريق callbacks، والشاشة هي المسؤولة عن الحالة والتنقل.
class IdentifyFruitAction {
  const IdentifyFruitAction._();

  static Future<void> run({
    required XFile image,
    required bool Function() isMounted,
    required VoidCallback onNotFound,
    required Future<void> Function(FruitResult result, Uint8List imageBytes)
        onIdentified,
    required VoidCallback onError,
    required VoidCallback onFinished,
  }) async {
    try {
      final FruitResult? result = await FruitApi.classify(image);

      if (!isMounted()) return;

      if (result == null) {
        onNotFound();
        return;
      }

      final imageBytes = await image.readAsBytes();
      if (!isMounted()) return;

      await onIdentified(result, imageBytes);
    } catch (e) {
      if (!isMounted()) return;
      onError();
    } finally {
      onFinished();
    }
  }
}
