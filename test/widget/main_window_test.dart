import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/main_window.dart';

import '../support/test_registry.dart';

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
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('card_save')));
    await tester.pump();
    expect(registry.getCard().name, 'Тестовый ВК');
  });

  for (final size in [const Size(480, 360), const Size(640, 480), const Size(820, 540), const Size(1152, 700)]) {
    testWidgets('разделы доступны в окне $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: commissariatTheme,
          home: MainWindow(registry: createTestRegistry()),
        ),
      );
      final save = find.byKey(const ValueKey('card_save'));
      await tester.ensureVisible(save);
      expect(save.hitTestable(), findsOneWidget);
      for (final section in ['employees', 'doctors', 'conscripts', 'units', 'reports']) {
        final nav = find.byKey(ValueKey('nav_$section'));
        await tester.ensureVisible(nav);
        await tester.pumpAndSettle();
        await tester.tap(nav);
        await tester.pumpAndSettle();
        final actionKey = section == 'reports' ? 'report_unassigned' : '${section}_add';
        final action = find.byKey(ValueKey(actionKey));
        await tester.ensureVisible(action);
        await tester.pumpAndSettle();
        expect(action.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  }
}
