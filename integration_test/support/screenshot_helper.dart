import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

Directory _projectScreenshotDir() {
  var dir = Directory.current;
  while (!File('${dir.path}${Platform.pathSeparator}pubspec.yaml').existsSync()) {
    final parent = dir.parent;
    if (parent.path == dir.path) {
      break;
    }
    dir = parent;
  }
  final out = Directory('${dir.path}${Platform.pathSeparator}artifacts${Platform.pathSeparator}screenshots');
  if (!out.existsSync()) {
    out.createSync(recursive: true);
  }
  return out;
}

/// Сохраняет PNG в artifacts/screenshots/ (gitignored).
Future<void> captureScenarioScreenshot(
  WidgetTester tester,
  IntegrationTestWidgetsFlutterBinding binding,
  String name,
) async {
  final file = File('${_projectScreenshotDir().path}${Platform.pathSeparator}$name.png');

  try {
    await binding.convertFlutterSurfaceToImage();
    final bytes = await binding.takeScreenshot(name);
    await file.writeAsBytes(bytes);
    return;
  } catch (_) {
    // На Windows takeScreenshot часто недоступен — fallback ниже.
  }

  final boundary = tester.renderObject(find.byKey(const ValueKey('screenshot_root'))) as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 1);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  if (byteData != null) {
    await file.writeAsBytes(byteData.buffer.asUint8List());
  }
}
