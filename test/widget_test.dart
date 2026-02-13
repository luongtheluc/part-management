// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('Login and navigate to dashboard', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the login screen is present by checking for the AppBar title.
    expect(find.descendant(of: find.byType(AppBar), matching: find.text('Login')), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);

    // Tap the login button.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    // Verify that the dashboard title is present.
    expect(find.text('Bảng điều khiển ERP'), findsOneWidget);

    // Verify that the dashboard cards are present.
    expect(find.text('Nhân sự'), findsOneWidget);
    expect(find.text('CRM'), findsOneWidget);
    expect(find.text('Hàng tồn kho'), findsOneWidget);
  });
}
