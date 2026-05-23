import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:coching/app.dart';

void main() {
  testWidgets('Login screen renders core fields and CTA',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CochingApp());
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('Empty submit shows validation errors',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CochingApp());
    await tester.pump();

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Please enter your email.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);
  });

  testWidgets('Password visibility toggle flips obscure state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CochingApp());
    await tester.pump();

    final toggle = find.byIcon(Icons.visibility_off_outlined);
    expect(toggle, findsOneWidget);

    await tester.tap(toggle);
    await tester.pump();

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });
}
