// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Calculator adds two numbers', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Calculator'), findsOneWidget);
    expect(find.byKey(const Key('calculator_display')), findsOneWidget);

    await tester.tap(find.text('7'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pumpAndSettle();

    expect(find.text('10'), findsOneWidget);
  });
}
