import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:banking_app/main.dart';

void main() {
  testWidgets('App starts at login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that we are on the login screen
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
