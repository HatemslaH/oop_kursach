import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_bootstrap.dart';
import 'package:oop_kursach/ui/main_window.dart';

import 'screenshot_helper.dart';

Future<AppBootstrap> bootJourneyApp({required String dbFile, bool seed = false}) =>
    AppBootstrap.create(AppConfig.fromDefines(dbPath: dbFile, clearDatabaseOnStart: true, seedDatabase: seed));

Widget journeyApp(AppBootstrap bootstrap) => RepaintBoundary(
  key: const ValueKey('screenshot_root'),
  child: MaterialApp(home: MainWindow(registry: bootstrap.registry)),
);

void configureDesktopSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1.0;
}

Future<void> goToNav(WidgetTester tester, String navKey) async {
  await tester.tap(find.byKey(ValueKey(navKey)));
  await tester.pumpAndSettle();
}

Future<void> tapVisibleKey(WidgetTester tester, String key) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> dismissSnackBars(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    if (find.byType(SnackBar).evaluate().isEmpty) {
      return;
    }
    await tester.pump(const Duration(milliseconds: 500));
  }
}

Future<void> pumpForSnackBar(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> shot(
  WidgetTester tester,
  IntegrationTestWidgetsFlutterBinding binding,
  String subfolder,
  String fileName,
) => captureScenarioScreenshot(tester, binding, subfolder: subfolder, fileName: fileName);

Future<void> fillPersonDialog(
  WidgetTester tester, {
  required String lastName,
  required String firstName,
  String middleName = '',
}) async {
  await tester.enterText(find.byKey(const ValueKey('field_lastName')), lastName);
  await tester.enterText(find.byKey(const ValueKey('field_firstName')), firstName);
  if (middleName.isNotEmpty) {
    final fields = find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextField));
    await tester.enterText(fields.at(2), middleName);
  }
  await tester.tap(find.byKey(const ValueKey('btn_dialog_ok')));
  await tester.pumpAndSettle();
}

Future<void> pickStaffRole(WidgetTester tester, String roleLabel) async {
  await tester.tap(find.text(roleLabel));
  await tester.pumpAndSettle();
}

Future<void> pickPhone(WidgetTester tester, String phone) async {
  await tester.enterText(find.byKey(const ValueKey('field_phone')), phone);
  await tester.tap(find.widgetWithText(FilledButton, 'OK'));
  await tester.pumpAndSettle();
}

Future<void> tapDialogOk(WidgetTester tester) async {
  await tester.tap(find.widgetWithText(FilledButton, 'OK'));
  await tester.pumpAndSettle();
}
