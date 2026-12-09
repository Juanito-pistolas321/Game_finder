import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:practica_dart/main.dart';

void main() {
  testWidgets('La app arranca sin errores', (WidgetTester tester) async {
    await tester.pumpWidget(const MiAplicacion());

    // Verifica que la app se construyó
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}