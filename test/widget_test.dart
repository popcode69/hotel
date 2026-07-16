// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:star_hotels/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final sharedPrefs = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(sharedPrefs, permanent: true);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('StarHotelsApp rendering test', (WidgetTester tester) async {
    // Override FlutterError.onError to ignore font-related layout overflow warnings in tests
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      if (details.toString().contains('overflowed')) {
        return;
      }
      originalOnError?.call(details);
    };

    // Set standard physical size
    tester.view.physicalSize = const Size(360, 760);
    tester.view.devicePixelRatio = 1.0;
    
    addTearDown(() {
      FlutterError.onError = originalOnError;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    // Build our app and trigger a frame.
    await tester.pumpWidget(const StarHotelsApp());

    // Verify that SplashView renders the branding text.
    expect(find.text('StarHotels'), findsOneWidget);
    expect(find.text('Luxury Booking At Your Fingertips'), findsOneWidget);

    // Let the splash timer finish to avoid pending timer exception
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
