import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/journey_helpers.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('полный путь пользователя (пустая БД)', (tester) async {
    configureDesktopSurface(tester);
    final bootstrap = await bootJourneyApp(dbFile: '.data/integration_journey.db', seed: false);
    await tester.pumpWidget(journeyApp(bootstrap));
    await tester.pumpAndSettle();
    try {
      // F1 — карточка военкомата
      await tester.enterText(find.byKey(const ValueKey('card_name')), '');
      await tester.enterText(find.byKey(const ValueKey('card_address')), '');
      await tester.enterText(find.byKey(const ValueKey('card_phone')), '');
      await shot(tester, binding, '01_commissariat_card', '01_empty');
      await tester.enterText(find.byKey(const ValueKey('card_name')), 'ВК интеграционный тест');
      await tester.enterText(find.byKey(const ValueKey('card_address')), 'г. Тестград, ул. Интеграционная, 1');
      await tester.enterText(find.byKey(const ValueKey('card_phone')), '+7 (999) 000-11-22');
      await shot(tester, binding, '01_commissariat_card', '02_filled');
      await tester.tap(find.byKey(const ValueKey('card_save')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '01_commissariat_card', '03_saved_dialog');
      expect(find.text('Карточка военкомата сохранена.'), findsOneWidget);
      await dismissOperationResultDialog(tester);

      // F2 — сотрудники
      await goToNav(tester, 'nav_employees');
      await shot(tester, binding, '02_employees', '01_list_empty');
      expect(tester.widget<FilledButton>(find.byKey(const ValueKey('employees_edit'))).onPressed, isNull);

      await tester.tap(find.byKey(const ValueKey('employees_add')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '02_employees', '02_add_dialog_empty');
      await fillPersonDialog(tester, lastName: 'Рябов', firstName: 'Илья', middleName: 'Петрович');
      await pickStaffRole(tester, 'Инспектор');
      await pickPhone(tester, '+7 900 555-01-01');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '02_employees', '03_after_add_dialog');
      await dismissOperationResultDialog(tester);

      await tester.tap(find.textContaining('Рябов'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '02_employees', '04_selected');
      await tester.tap(find.byKey(const ValueKey('employees_edit')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('field_lastName')), 'Рябов');
      await tester.enterText(find.byKey(const ValueKey('field_firstName')), 'Илья');
      await shot(tester, binding, '02_employees', '05_edit_form');
      await pickStaffRole(tester, 'Делопроизводитель');
      await pickPhone(tester, '+7 900 555-01-02');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '02_employees', '06_after_edit_dialog');
      await dismissOperationResultDialog(tester);

      await tester.tap(find.byKey(const ValueKey('employees_add')));
      await tester.pumpAndSettle();
      await fillPersonDialog(tester, lastName: 'Удаляемый', firstName: 'Сотрудник');
      await pickStaffRole(tester, 'Делопроизводитель');
      await pickPhone(tester, '+7 900 000-00-00');
      await dismissOperationResultDialog(tester);
      await tester.tap(find.textContaining('Удаляемый'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '02_employees', '07_before_delete');
      await tester.tap(find.byKey(const ValueKey('employees_remove')));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '02_employees', '08_after_delete_dialog');
      await dismissOperationResultDialog(tester);

      // F3 — врачи
      await goToNav(tester, 'nav_doctors');
      await shot(tester, binding, '03_doctors', '01_list_empty');
      await tester.tap(find.byKey(const ValueKey('doctors_add')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '03_doctors', '02_add_dialog');
      await fillPersonDialog(tester, lastName: 'Зайцев', firstName: 'Николай', middleName: 'Иванович');
      await tester.enterText(find.byKey(const ValueKey('field_years')), '10');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '03_doctors', '03_after_add_dialog');
      await dismissOperationResultDialog(tester);

      await tester.tap(find.byKey(const ValueKey('doctors_add')));
      await tester.pumpAndSettle();
      await fillPersonDialog(tester, lastName: 'Белова', firstName: 'Светлана');
      await tester.enterText(find.byKey(const ValueKey('field_years')), '8');
      await tapDialogOk(tester);
      await dismissOperationResultDialog(tester);

      await tester.tap(find.textContaining('Зайцев'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('doctors_edit')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '03_doctors', '04_edit_form');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '03_doctors', '05_after_edit_dialog');
      await dismissOperationResultDialog(tester);

      // F4 — призывники
      await goToNav(tester, 'nav_conscripts');
      await shot(tester, binding, '04_conscripts', '01_list_empty');
      await tester.tap(find.byKey(const ValueKey('conscripts_add')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '04_conscripts', '02_add_person_dialog');
      await fillPersonDialog(tester, lastName: 'Тестов', firstName: 'Артём', middleName: 'Сергеевич');
      await tester.enterText(find.byKey(const ValueKey('field_address')), 'г. Тестград, д. 1');
      await tester.enterText(find.byKey(const ValueKey('field_vus')), 'водитель');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '04_conscripts', '03_after_add_dialog');
      await dismissOperationResultDialog(tester);

      await tester.tap(find.textContaining('Тестов'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('conscripts_edit')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '04_conscripts', '04_edit_extra_form');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '04_conscripts', '05_after_edit_dialog');
      await dismissOperationResultDialog(tester);

      // F5–F6 — части и места
      await goToNav(tester, 'nav_units');
      await shot(tester, binding, '05_units_posts', '01_lists_empty');
      await tester.tap(find.byKey(const ValueKey('units_add')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '05_units_posts', '02_unit_dialog');
      await tester.enterText(find.byKey(const ValueKey('unit_number')), '99001');
      await tester.enterText(find.byKey(const ValueKey('unit_name')), 'Часть тестовая');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await dismissOperationResultDialog(tester);
      await shot(tester, binding, '05_units_posts', '03_after_unit_add');

      await tester.tap(find.textContaining('99001'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('posts_add')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '05_units_posts', '04_post_dialog');
      await tester.enterText(find.byKey(const ValueKey('post_title')), 'Водитель');
      await tester.enterText(find.byKey(const ValueKey('post_vus')), 'водитель');
      await tester.enterText(find.byKey(const ValueKey('post_slots')), '2');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await dismissOperationResultDialog(tester);
      await shot(tester, binding, '05_units_posts', '05_after_post_add');

      await tester.tap(find.textContaining('Водитель'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('posts_edit')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '05_units_posts', '06_post_edit_form');
      await tapDialogOk(tester);
      await pumpForOperationResultDialog(tester);
      await dismissOperationResultDialog(tester);
      await shot(tester, binding, '05_units_posts', '07_after_post_edit');

      // F7 — осмотр
      await goToNav(tester, 'nav_conscripts');
      await tester.tap(find.textContaining('Тестов'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('conscripts_exam')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '06_examination', '01_dialog');
      await tester.enterText(find.byKey(const ValueKey('exam_conclusion')), 'Годен к службе по результатам осмотра.');
      await shot(tester, binding, '06_examination', '02_filled');
      await tester.tap(find.byKey(const ValueKey('exam_confirm')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '06_examination', '03_saved_dialog');
      await dismissOperationResultDialog(tester);

      // F8 — категория на карточке
      await tapVisibleKey(tester, 'conscripts_card');
      await shot(tester, binding, '07_conscript_card', '01_category_visible');
      await tester.tap(find.text('Закрыть'));
      await tester.pumpAndSettle();
      // F9–F10 — распределение
      await tapVisibleKey(tester, 'conscripts_assign');
      await shot(tester, binding, '08_assignment', '01_dialog');
      await tester.enterText(find.byKey(const ValueKey('assign_order')), 'INT-001/2026');
      await shot(tester, binding, '08_assignment', '02_filled');
      await tester.tap(find.byKey(const ValueKey('assign_confirm')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '08_assignment', '03_success_dialog');
      await dismissOperationResultDialog(tester);

      // F11 — отмена распределения (диалог распределения ещё открыт)
      expect(find.byKey(const ValueKey('assignment_dialog')), findsOneWidget);
      await shot(tester, binding, '09_cancel_assignment', '01_dialog_assigned');
      await tester.tap(find.byKey(const ValueKey('assign_cancel_assignment')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '09_cancel_assignment', '02_after_cancel_dialog');
      await dismissOperationResultDialog(tester);
      await tester.tap(find.text('Закрыть'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '09_cancel_assignment', '03_list_after_cancel');

      // F12 — отказ осмотра без заключения
      await tester.tap(find.byKey(const ValueKey('conscripts_add')));
      await tester.pumpAndSettle();
      await fillPersonDialog(tester, lastName: 'Отказов', firstName: 'Осмотр');
      await tester.enterText(find.byKey(const ValueKey('field_address')), 'адрес');
      await tapDialogOk(tester);
      await dismissOperationResultDialog(tester);
      await tester.tap(find.textContaining('Отказов'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('conscripts_exam')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '10_rejections', '01_exam_empty');
      await tester.tap(find.byKey(const ValueKey('exam_confirm')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '10_rejections', '02_exam_rejected_dialog');
      await dismissOperationResultDialog(tester);
      await tester.tap(find.byKey(const ValueKey('exam_cancel')));
      await tester.pumpAndSettle();

      // F13 — отказ распределения без приказа
      await tester.tap(find.textContaining('Тестов'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('conscripts_assign')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('assign_order')), '');
      await shot(tester, binding, '10_rejections', '03_assign_no_order');
      await tester.tap(find.byKey(const ValueKey('assign_confirm')));
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '10_rejections', '04_assign_rejected_dialog');
      await dismissOperationResultDialog(tester);
      await tester.tap(find.text('Закрыть'));
      await tester.pumpAndSettle();

      // F14 — отчёты
      await goToNav(tester, 'nav_reports');
      await shot(tester, binding, '11_reports', '01_initial');
      await tester.tap(find.byKey(const ValueKey('report_unassigned')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '11_reports', '02_unassigned');
      await tester.tap(find.byKey(const ValueKey('report_occupancy')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '11_reports', '03_occupancy');
      await tester.tap(find.byKey(const ValueKey('report_card')));
      await tester.pumpAndSettle();
      await shot(tester, binding, '11_reports', '04_card_report');
    } finally {
      await bootstrap.dispose();
    }
  });

  testWidgets('S11 — запреты удаления (демо-данные)', (tester) async {
    configureDesktopSurface(tester);
    final bootstrap = await bootJourneyApp(dbFile: '.data/integration_guards.db', seed: true);
    await tester.pumpWidget(journeyApp(bootstrap));
    await tester.pumpAndSettle();
    try {
      await goToNav(tester, 'nav_doctors');
      await tester.tap(find.textContaining('Сидорова'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '12_delete_guards', '01_doctor_selected');
      await tester.tap(find.byKey(const ValueKey('doctors_remove')));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      expect(find.textContaining('осмотры'), findsOneWidget);
      await shot(tester, binding, '12_delete_guards', '02_doctor_guard_dialog');
      await dismissOperationResultDialog(tester);

      await goToNav(tester, 'nav_employees');
      await tester.tap(find.textContaining('Петров'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '12_delete_guards', '03_employee_selected');
      await tester.tap(find.byKey(const ValueKey('employees_remove')));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '12_delete_guards', '04_employee_guard_dialog');
      await dismissOperationResultDialog(tester);

      await goToNav(tester, 'nav_conscripts');
      await tester.tap(find.textContaining('Иванов'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '12_delete_guards', '05_conscript_selected');
      await tester.tap(find.byKey(const ValueKey('conscripts_remove')));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '12_delete_guards', '06_conscript_guard_dialog');
      await dismissOperationResultDialog(tester);

      await goToNav(tester, 'nav_units');
      final groundUnit = bootstrap.registry.listUnits().firstWhere((u) => u.number == '12345');
      final assignedPost = bootstrap.registry.postsOf(groundUnit.id).firstWhere((p) => p.postTitle == 'Водитель');
      await tester.tap(find.text('${groundUnit.number} — ${groundUnit.name}'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '12_delete_guards', '07_unit_selected');
      await tapVisibleKey(tester, 'units_remove');
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '12_delete_guards', '08_unit_guard_dialog');
      await dismissOperationResultDialog(tester);

      await tester.tap(find.text('${groundUnit.number} — ${groundUnit.name}'));
      await tester.pumpAndSettle();
      final postInList = find.descendant(
        of: find.byKey(const ValueKey('posts_list')),
        matching: find.text(assignedPost.postTitle),
      );
      expect(postInList, findsOneWidget);
      await tester.tap(postInList);
      await tester.pumpAndSettle();
      await shot(tester, binding, '12_delete_guards', '09_post_selected');
      await tapVisibleKey(tester, 'posts_remove');
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'confirm_remove');
      await pumpForOperationResultDialog(tester);
      await shot(tester, binding, '12_delete_guards', '10_post_guard_dialog');
      await dismissOperationResultDialog(tester);
    } finally {
      await bootstrap.dispose();
    }
  });

  testWidgets('Тёмная тема, свёрнутое меню и смена отчёта', (tester) async {
    configureDesktopSurface(tester);
    final bootstrap = await bootJourneyApp(dbFile: '.data/integration_theme.db', seed: true);
    try {
      await tester.pumpWidget(journeyApp(bootstrap));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'toggle_theme');
      final window = find.byKey(const ValueKey('main_window'));
      expect(Theme.of(tester.element(window)).brightness, Brightness.dark);
      await goToNav(tester, 'nav_conscripts');
      await shot(tester, binding, '13_appearance', '01_dark');
      await tapVisibleKey(tester, 'toggle_sidebar');
      await goToNav(tester, 'nav_units');
      await tester.tap(find.textContaining('12345'));
      await tester.pumpAndSettle();
      await shot(tester, binding, '13_appearance', '02_units');
      await goToNav(tester, 'nav_reports');
      await tapVisibleKey(tester, 'report_occupancy');
      expect(find.byKey(const ValueKey('report_occupancy_list')), findsOneWidget);
      await shot(tester, binding, '13_appearance', '03_occupancy');
      await tapVisibleKey(tester, 'toggle_theme');
      expect(Theme.of(tester.element(window)).brightness, Brightness.light);
      await tapVisibleKey(tester, 'toggle_sidebar');
      await shot(tester, binding, '13_appearance', '04_light');
      final press = await tester.startGesture(tester.getCenter(find.byKey(const ValueKey('report_card'))));
      await shot(tester, binding, '13_appearance', '05_pressed');
      await press.up();
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'report_person');
      await tester.tap(find.textContaining('Васильев').last);
      await tester.pumpAndSettle();
      expect(find.text('Психически здоров.'), findsOneWidget);
      await shot(tester, binding, '13_appearance', '06_history');
      await goToNav(tester, 'nav_conscripts');
      await tester.tap(find.textContaining('Васильев'));
      await tester.pumpAndSettle();
      await tapVisibleKey(tester, 'conscripts_card');
      await shot(tester, binding, '13_appearance', '07_person');
    } finally {
      await bootstrap.dispose();
    }
  });
}
