// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_manos_unidas_1/main.dart';

void main() {
  testWidgets('Manos Unidas app loads login screen successfully', (
    WidgetTester tester,
  ) async {
    // 1. Construye nuestra aplicación y dispara un frame.
    await tester.pumpWidget(const ManosUnidasApp());

    // 2. Verifica que el título principal de la aplicación aparezca en pantalla.
    expect(find.text('Manos Unidas'), findsOneWidget);

    // 3. Verifica que el subtítulo o lema de la app esté presente.
    expect(find.text('Mujeres impulsando mujeres'), findsOneWidget);

    // 4. Verifica que el botón de iniciar sesión esté presente inicialmente.
    expect(find.text('Iniciar Sesión'), findsWidgets);
  });
}
