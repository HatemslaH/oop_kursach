import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../support/test_registry.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/main_window.dart';

void main() {
  testWidgets('карточка военкомата сохраняется', (tester) async {
    final registry = createTestRegistry();
    await tester.pumpWidget(
      MaterialApp(
        theme: commissariatTheme,
        home: MainWindow(registry: registry),
      ),
    );
    await tester.enterText(find.byKey(const ValueKey('card_name')), 'Тестовый ВК');
    await tester.tap(find.byKey(const ValueKey('card_save')));
    await tester.pump();
    expect(registry.getCard().name, 'Тестовый ВК');
  });
}
