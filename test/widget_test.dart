import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('App has correct title and icon', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      find.text("AV-31: Ivan's last Flutter App"),
      findsOneWidget,
    );

    expect(
      find.byIcon(Icons.electric_car),
      findsOneWidget,
    );
  });
}
