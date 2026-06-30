import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:crud_todo/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen shows email and password fields',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
  });
}
