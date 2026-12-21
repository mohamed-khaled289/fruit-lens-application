import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/screens/add_image/add_image_screen.dart';
import 'package:flutter_application_1/screens/get_started_screen.dart';
import 'package:flutter_application_1/screens/resultscreen.dart';
import 'package:flutter_application_1/screens/splash_screen.dart';

/// أسماء الشاشات والتنقّل بينها.
///
/// بدل ما كل شاشة تبني الشاشة اللي بعدها بنفسها،
/// كل شاشة ليها اسم ثابت هنا، والتنقّل بيبقى بالاسم:
///
/// Navigator.pushNamed(context, AppRoutes.addImage);
///
/// الشاشات اللي مش محتاجة بيانات بتتبني من خريطة [routes]،
/// وشاشة النتيجة محتاجة بيانات، فبتتبني من [onGenerateRoute]
/// والبيانات بتتبعت معاها في [ResultRouteArguments].
abstract final class AppRoutes {
  static const splash = '/';
  static const getStarted = '/get-started';
  static const addImage = '/add-image';
  static const result = '/result';

  /// الشاشات اللي بتتبني من غير بيانات.
  static final routes = <String, WidgetBuilder>{
    splash: (_) => const SplashScreen(),
    getStarted: (_) => const GetStartedScreen(),
    addImage: (_) => const AddImageScreen(),
  };

  /// الشاشات اللي محتاجة بيانات وهي بتتبني.
  ///
  /// أي اسم مش معروف بيرجع لشاشة البداية بدل ما التطبيق يقع.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case result:
        final arguments = settings.arguments! as ResultRouteArguments;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ResultScreen(
            result: arguments.result,
            imageBytes: arguments.imageBytes,
          ),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
    }
  }
}

/// البيانات اللي شاشة النتيجة محتاجاها وهي بتفتح:
/// نتيجة التصنيف، والصورة اللي المستخدم اختارها.
class ResultRouteArguments {
  const ResultRouteArguments({
    required this.result,
    required this.imageBytes,
  });

  final FruitResult result;
  final Uint8List imageBytes;
}
