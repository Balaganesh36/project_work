// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:project_work/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());

    // Wait for any async layout (like images, fonts)
    await tester.pumpAndSettle();

    // Verify that the app title from your AppBar is present
    expect(find.text('TNQTECH'), findsOneWidget);
  });
}
