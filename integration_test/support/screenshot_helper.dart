import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as p;

Directory _projectScreenshotDir() {
  var dir = Directory.current;
  for (var i = 0; i < 12; i++) {
    if (File(p.join(dir.path, 'pubspec.yaml')).existsSync()) {
      final out = Directory(p.join(dir.path, 'artifacts', 'screenshots'));
      if (!out.existsSync()) {
        out.createSync(recursive: true);
      }
      return out;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      break;
    }
    dir = parent;
  }
  final fallback = Directory(p.join(Directory.current.path, 'artifacts', 'screenshots'));
  if (!fallback.existsSync()) {
    fallback.createSync(recursive: true);
  }
  return fallback;
}

/// Сохраняет PNG в artifacts/screenshots/&lt;subfolder&gt;/&lt;fileName&gt;.png (gitignored).
Future<void> captureScenarioScreenshot(
  WidgetTester tester,
  IntegrationTestWidgetsFlutterBinding binding, {
  required String subfolder,
  required String fileName,
}) async {
  final folder = Directory(p.join(_projectScreenshotDir().path, subfolder));
  if (!folder.existsSync()) {
    folder.createSync(recursive: true);
  }
  final file = File(p.join(folder.path, '$fileName.png'));
  final shotName = '$subfolder/$fileName';

  await tester.pumpAndSettle();

  try {
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle();
    final bytes = await binding.takeScreenshot(shotName);
    if (bytes.isNotEmpty) {
      await file.writeAsBytes(bytes, flush: true);
      return;
    }
  } catch (_) {
    // На Windows takeScreenshot часто недоступен — fallback ниже.
  }

  final finder = find.byKey(const ValueKey('screenshot_root'));
  if (finder.evaluate().isEmpty) {
    throw TestFailure('screenshot_root не найден для $shotName');
  }
  final boundary = tester.renderObject(finder) as RenderRepaintBoundary;
  await tester.binding.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw TestFailure('Не удалось закодировать PNG для $shotName');
    }
    await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
  });

  if (!file.existsSync() || file.lengthSync() < 100) {
    throw TestFailure('Скриншот не записан: ${file.path}');
  }
}
