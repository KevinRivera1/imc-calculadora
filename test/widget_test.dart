// This is a basic Flutter widget test that verifies the BMI calculation flow.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mi_primera_calculadora/main.dart';

void main() {
  testWidgets('calculates BMI from the default weight and height', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    // Home screen renders the calculator inputs.
    expect(find.text('Mi Calculadora'), findsOneWidget);
    expect(find.text('HOMBRE'), findsOneWidget);
    expect(find.text('FEMENINO'), findsOneWidget);
    expect(find.text('ALTURA'), findsOneWidget);
    expect(find.text('PESO'), findsOneWidget);
    expect(find.text('EDAD'), findsOneWidget);
    expect(find.text('Calcular'), findsOneWidget);

    // Default values are 80 kg and 170 cm, so BMI = 27.68 (overweight).
    await tester.tap(find.text('Calcular'));
    await tester.pumpAndSettle();

    expect(find.text('Tu resultado'), findsOneWidget);
    expect(find.text('27.68 peso'), findsOneWidget);
    expect(find.text('SOBREPESO'), findsOneWidget);
  });
}
