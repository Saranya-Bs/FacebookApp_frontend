import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:facebook_app_ui/main.dart';

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp(isLoggedIn: false));

    // Check that LoginPage renders
    expect(find.text("LogIn"), findsOneWidget);
  });
}
