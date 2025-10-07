// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:waiting_room_app/main.dart';
void main() {
  testWidgets('WaitingRoomApp launches correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WaitingRoomApp());

    // Verify that the app bar title is correct.
    expect(find.text('Local Waiting Room'), findsOneWidget);

    // Verify that the "Add" button exists.
    expect(find.text('Add'), findsOneWidget);

    // Verify that the text field exists.
    expect(find.byType(TextField), findsOneWidget);
  });
}
