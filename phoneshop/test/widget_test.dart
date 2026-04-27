import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:phoneshop/main.dart';

void main() {

  testWidgets('App smoke test', (WidgetTester tester) async {

    // Build the app
    await tester.pumpWidget(const PhoneShopApp());

    // Wait for UI to load
    await tester.pumpAndSettle();

    // Check if Login text is present
    expect(find.text('Login'), findsOneWidget);

  });

}