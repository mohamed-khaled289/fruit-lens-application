// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/constants/app_constants.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';
import 'package:flutter_application_1/screens/add_image/add_image_screen.dart';
import 'package:flutter_application_1/screens/get_started_screen.dart';
import 'package:flutter_application_1/screens/resultscreen.dart';

void main() {
  testWidgets('splash transitions to Get Started after splash delay', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Loading...'), findsOneWidget);
    expect(find.text('Get started'), findsNothing);

    final almostDone =
        AppDurations.splashDelay - const Duration(milliseconds: 1);
    await tester.pump(almostDone);
    expect(find.text('Get started'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('Get Started image and button fit a compact screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: GetStartedScreen()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('Add Image screen renders picker box cleanly on compact screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AddImageScreen()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Add an Image'), findsOneWidget);
  });

  testWidgets('Result screen displays the selected image without cropping', (
    WidgetTester tester,
  ) async {
    final selectedImageBytes = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
    );
    const result = FruitResult(
      imagePath: 'unused.png',
      name: 'Apple',
      confidence: 99,
      calories: '52',
      origin: 'Unknown',
      season: 'Fall',
      color: 'Red',
      taste: 'Sweet',
      storage: 'Cool',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ResultScreen(result: result, imageBytes: selectedImageBytes),
      ),
    );

    final selectedImage = tester.widget<Image>(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is MemoryImage &&
            (widget.image as MemoryImage).bytes == selectedImageBytes,
      ),
    );
    expect(selectedImage.fit, BoxFit.contain);
  });
}
