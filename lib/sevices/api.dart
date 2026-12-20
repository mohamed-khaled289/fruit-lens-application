import 'dart:convert';

import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class FruitApi {
  // الـ emulator بيشوف اللابتوب على العنوان ده
  static const baseUrl = 'http://10.0.2.2:8000';

  /// بيبعت الصورة للسيرفر. بيرجّع FruitResult، أو null لو الفاكهة مش معروفة.
  static Future<FruitResult?> classify(XFile image) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/classify'),
    );

    request.files.add(
      http.MultipartFile.fromBytes(
        'image',
        await image.readAsBytes(),
        filename: image.name,
      ),
    );

    final streamed = await request.send().timeout(const Duration(seconds: 20));
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode != 200) {
      throw Exception('Server error ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    if (json['status'] != 'ok') return null;

    return FruitResult.fromJson(json);
  }
}
