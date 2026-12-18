import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows an addition result after tapping calculator buttons', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MyApp());

    for (final label in ['2', '+', '3', '=']) {
      await tester.tap(find.widgetWithText(ElevatedButton, label));
    }
    await tester.pump();

    expect(find.text('2 + 3 ='), findsOneWidget);
    expect(find.text('5'), findsNWidgets(2)); // Display and digit button.
  });
}
