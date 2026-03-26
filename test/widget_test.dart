// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:new_1/main.dart';

void main() {
  testWidgets('Task manager displays empty state', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TaskManagerApp());

    // Verify that the empty state is displayed.
    expect(find.text('No Tasks Yet'), findsOneWidget);
    expect(find.text('Create your first task to get started'), findsOneWidget);

    // Verify that the FAB is present
    expect(find.byIcon(Icons.add_rounded), findsOneWidget);
  });
}
