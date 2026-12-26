import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/data/seed_data.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/appearance_settings.dart';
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
  tester.view.physicalSize = compact ? const Size(480, 360) : const Size(1200, 780);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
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
    expect(find.text(second.address), findsOneWidget);
  });

  testWidgets('смена темы и ширины меню сохраняет запрос и выбор', (tester) async {
    await open(tester, 'employees');
    await tester.enterText(byKey('list_search'), 'Морозова');
    await tester.pumpAndSettle();
    await tap(tester, find.textContaining('Морозова Елена'));
    final window = byKey('main_window');
    Color surface() => Theme.of(tester.element(window)).colorScheme.surface;
    final initial = surface();
    await tester.tap(byKey('toggle_theme'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    final intermediate = surface();
    expect(intermediate, isNot(initial));
    await tester.pumpAndSettle();
    expect(surface(), isNot(intermediate));
    expect(Theme.of(tester.element(window)).brightness, Brightness.dark);
    double width() => tester.getSize(byKey('main_nav')).width;
    final expanded = width();
    await tester.tap(byKey('toggle_sidebar'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 130));
    final middle = width();
    final transform = tester.widget<Transform>(byKey('sidebar_arrow')).transform;
    expect(transform.entry(0, 0).abs(), lessThan(1));
    expect(transform.entry(1, 0).abs(), greaterThan(0));
    final textOpacity = tester
        .widget<Opacity>(find.descendant(of: byKey('nav_employees'), matching: find.byType(Opacity)))
        .opacity;
    expect(textOpacity, inExclusiveRange(0.0, 1.0));
    await tester.pumpAndSettle();
    expect(middle, greaterThan(width()));
    expect(middle, lessThan(expanded));
    for (final key in ['nav_card', 'toggle_theme', 'toggle_sidebar']) {
      expect(find.descendant(of: byKey(key), matching: find.byType(Tooltip)), findsNothing);
    }
    await tap(tester, byKey('toggle_sidebar'));
    expect(width(), expanded);
    expect(tester.widget<TextField>(byKey('list_search')).controller!.text, 'Морозова');
    expect(tester.widget<FilledButton>(byKey('employees_edit')).onPressed, isNotNull);
    await tap(tester, byKey('employees_edit'));
    expect(Theme.of(tester.element(find.byType(AlertDialog))).brightness, Brightness.dark);
  });

  testWidgets('быстрый поиск не оставляет скрытых записей', (tester) async {
    final registry = await open(tester, 'conscripts');
    final search = byKey('list_search');
    await tester.enterText(search, 'Иванов');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 55));
    expect(find.textContaining('Смирнов'), findsOneWidget);
    expect(find.textContaining('Смирнов').hitTestable(), findsNothing);
    for (final query in ['', 'смир', 'нет совпадений', 'поп', 'ив', '']) {
      await tester.enterText(search, query);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 35));
    }
    await tester.pumpAndSettle();
    for (final person in registry.listConscripts()) {
      expect(find.text(person.fullName()), findsOneWidget);
    }
  });

  testWidgets('смена части убирает предыдущие места и сбрасывает выбор', (tester) async {
    await open(tester, 'units');
    await tap(tester, find.textContaining('12345'));
    await tap(tester, find.text('Водитель'));
    await tester.tap(find.textContaining('67890'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(find.text('Водитель').hitTestable(), findsNothing);
    await tester.pumpAndSettle();
    expect(find.text('Водитель'), findsNothing);
    expect(find.text('Техник ВС'), findsOneWidget);
    expect(tester.widget<FilledButton>(byKey('posts_edit')).onPressed, isNull);
  });

  testWidgets('в узком окне меню закрывается после выбора отчётов', (tester) async {
    await open(tester, 'employees', compact: true);
    final width = tester.getSize(byKey('main_nav')).width;
    await tap(tester, byKey('toggle_sidebar'));
    expect(tester.getSize(byKey('main_nav')).width, greaterThan(width));
    await tap(tester, byKey('nav_reports'));
    expect(tester.getSize(byKey('main_nav')).width, width);
    await tap(tester, byKey('report_occupancy'));
    expect(byKey('report_occupancy_list'), findsOneWidget);
    await tap(tester, byKey('report_card'));
    expect(byKey('report_card_body'), findsOneWidget);
  });

  testWidgets('при массовой фильтрации можно вернуться к полному списку', (tester) async {
    final registry = createTestRegistry();
    for (var i = 1; i <= 100; i++) {
      registry.addConscript(
        lastName: 'Тестов',
        firstName: 'Запись $i',
        middleName: '',
        birthDate: DateTime(2001),
        address: '',
        education: '',
        specialtyCode: '',
      );
    }
    await tester.pumpWidget(
      MaterialApp(
        theme: commissariatTheme,
        home: MainWindow(registry: registry),
      ),
    );
    await tap(tester, byKey('nav_conscripts'));
    await tester.enterText(byKey('list_search'), '100');
    await tester.pumpAndSettle();
    expect(find.text('Тестов Запись 100'), findsOneWidget);
    await tap(tester, find.byTooltip('Очистить поиск'));
    expect(find.text('Тестов Запись 1'), findsOneWidget);
  });

  testWidgets('тема и положение меню восстанавливаются при повторном запуске', (tester) async {
    final directory = Directory.systemTemp.createTempSync('appearance_test_');
    addTearDown(() => directory.deleteSync(recursive: true));
    final file = File('${directory.path}/appearance.json');
    tester.view.physicalSize = const Size(1200, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Future<void> restart() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        MaterialApp(
          theme: commissariatTheme,
          home: MainWindow(registry: createTestRegistry(), appearanceStore: AppearanceStore(file)),
        ),
      );
      await tester.pumpAndSettle();
    }

    await restart();
    final expanded = tester.getSize(byKey('main_nav')).width;
    await tap(tester, byKey('toggle_theme'));
    await tap(tester, byKey('toggle_sidebar'));
    await restart();
    expect(Theme.of(tester.element(byKey('main_window'))).brightness, Brightness.dark);
    expect(tester.getSize(byKey('main_nav')).width, lessThan(expanded));
    tester.view.physicalSize = const Size(640, 480);
    await tester.pumpAndSettle();
    await tap(tester, byKey('toggle_sidebar'));
    await restart();
    expect(tester.getSize(byKey('main_nav')).width, expanded);
    tester.view.physicalSize = const Size(1200, 780);
    await tester.pumpAndSettle();
    expect(tester.getSize(byKey('main_nav')).width, lessThan(expanded));
    file.writeAsStringSync('{');
    await restart();
    expect(Theme.of(tester.element(byKey('main_window'))).brightness, Brightness.light);
    expect(tester.getSize(byKey('main_nav')).width, expanded);
  });
}
