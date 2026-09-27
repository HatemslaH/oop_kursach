import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_bootstrap.dart';
import 'package:oop_kursach/ui/main_window.dart';

import 'support/screenshot_helper.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  var scenarioIndex = 0;

  Future<AppBootstrap> boot() async {
    scenarioIndex++;
    return AppBootstrap.create(
      AppConfig.fromDefines(
        dbPath: '.data/test_integration_$scenarioIndex.db',
        clearDatabaseOnStart: true,
        seedDatabase: true,
      ),
    );
  }

  Widget app(AppBootstrap bootstrap) => RepaintBoundary(
    key: const ValueKey('screenshot_root'),
    child: MaterialApp(home: MainWindow(registry: bootstrap.registry)),
  );

  Future<void> goTo(WidgetTester tester, String navKey) async {
    await tester.tap(find.byKey(ValueKey(navKey)));
    await tester.pumpAndSettle();
  }

  testWidgets('S01–S11 сценарии UI и скриншоты', (tester) async {
    var bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S01_card');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_employees');
    await captureScenarioScreenshot(tester, binding, 'S02_employees');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_doctors');
    await captureScenarioScreenshot(tester, binding, 'S03_doctors');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_conscripts');
    await captureScenarioScreenshot(tester, binding, 'S04_conscripts');
    expect(find.textContaining('Иванов'), findsWidgets);
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_units');
    await captureScenarioScreenshot(tester, binding, 'S05_units_posts');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_conscripts');
    await tester.tap(find.textContaining('Иванов'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('conscripts_card')));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S06_conscript_card');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_conscripts');
    await tester.tap(find.textContaining('Иванов'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('conscripts_assign')));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S07_assignment_dialog');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_conscripts');
    await captureScenarioScreenshot(tester, binding, 'S08_conscripts_list');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_reports');
    await tester.tap(find.byKey(const ValueKey('report_occupancy')));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S09_occupancy');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await goTo(tester, 'nav_reports');
    await tester.tap(find.byKey(const ValueKey('report_unassigned')));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S10_unassigned');
    await bootstrap.dispose();

    bootstrap = await boot();
    await tester.pumpWidget(app(bootstrap));
    await tester.pumpAndSettle();
    await captureScenarioScreenshot(tester, binding, 'S11_main_seed');
    await bootstrap.dispose();
  });
}
