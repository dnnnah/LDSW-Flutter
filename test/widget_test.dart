import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catalogo_movil/main.dart';

void main() {
  testWidgets('GameVault smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GameVaultApp());
    expect(find.text('GameVault'), findsWidgets);
  });
}
