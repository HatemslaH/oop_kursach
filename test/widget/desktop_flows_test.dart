import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/data/seed_data.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/main_window.dart';

import '../support/test_registry.dart';

Finder byKey(String key) => find.byKey(ValueKey(key));

Future<void> tap(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<CommissariatRegistry> open(WidgetTester tester, String section, {bool compact = false}) async {
  await tester.binding.setSurfaceSize(compact ? const Size(480, 360) : const Size(1200, 780));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final registry = createTestRegistry();
  await seedDatabase(registry);
  await tester.pumpWidget(
    MaterialApp(
      theme: commissariatTheme,
      home: MainWindow(registry: registry),
    ),
  );
  await tap(tester, byKey('nav_$section'));
  return registry;
}

void main() {
  testWidgets('поиск сбрасывает выбор, отмена удаления сохраняет запись', (tester) async {
    final registry = await open(tester, 'employees');
    final count = registry.listEmployees().length;
    await tap(tester, find.textContaining('Волков'));
    await tester.enterText(byKey('list_search'), 'елена МОРОЗ');
    await tester.pumpAndSettle();
    expect(find.textContaining('Волков'), findsNothing);
    expect(find.textContaining('Морозова'), findsOneWidget);
    expect(tester.widget<FilledButton>(byKey('employees_remove')).onPressed, isNull);
    await tap(tester, find.byTooltip('Очистить поиск'));
    await tap(tester, find.textContaining('Волков'));
    await tap(tester, byKey('employees_remove'));
    expect(byKey('confirm_remove'), findsOneWidget);
    await tap(tester, find.text('Отмена'));
    expect(registry.listEmployees(), hasLength(count));
    expect(find.textContaining('Волков'), findsOneWidget);
  });

  testWidgets('на узком экране места соответствуют выбранной части', (tester) async {
    await open(tester, 'units', compact: true);
    await tap(tester, find.textContaining('12345'));
    await tap(tester, byKey('posts_tab'));
    expect(find.text('Водитель'), findsOneWidget);
    expect(tester.widget<FilledButton>(byKey('posts_add')).onPressed, isNotNull);
  });

  testWidgets('при ошибке в форме врача введённые данные сохраняются', (tester) async {
    final registry = await open(tester, 'doctors', compact: true);
    final count = registry.listDoctors().length;
    await tap(tester, byKey('doctors_add'));
    await tester.enterText(byKey('field_lastName'), 'Орлова');
    await tap(tester, byKey('btn_dialog_ok'));
    expect(find.text('Введите имя'), findsOneWidget);
    expect(find.text('Орлова'), findsOneWidget);
    expect(registry.listDoctors(), hasLength(count));
    await tester.enterText(byKey('field_firstName'), 'Анна');
    await tap(tester, byKey('btn_dialog_ok'));
    expect(registry.listDoctors().any((d) => d.fullName() == 'Орлова Анна'), isTrue);
  });

  testWidgets('в отчёте доступна карточка другого призывника', (tester) async {
    final registry = await open(tester, 'reports');
    final second = registry.listConscripts()[1];
    await tap(tester, byKey('report_card'));
    await tap(tester, byKey('report_person'));
    await tap(tester, find.text(second.fullName()).last);
    expect(find.text('Адрес: ${second.address}'), findsOneWidget);
  });
}
