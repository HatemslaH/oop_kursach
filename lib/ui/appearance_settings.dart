import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

class AppearanceSettings {
  const AppearanceSettings({this.dark = false, this.collapsed = false, this.overlayOpen = false});

  final bool dark;
  final bool collapsed;
  final bool overlayOpen;
}

class AppearanceStore {
  const AppearanceStore(this.file);
  final File file;

  factory AppearanceStore.forCurrentUser() {
    final env = Platform.environment;
    final root = Platform.isWindows ? env['APPDATA'] : env['XDG_CONFIG_HOME'];
    final home = env['HOME'] ?? env['USERPROFILE'];
    final config = root != null && root.isNotEmpty
        ? root
        : home == null
        ? '.data'
        : p.join(home, '.config');
    return AppearanceStore(File(p.join(config, 'oop_kursach', 'appearance.json')));
  }

  AppearanceSettings load() {
    try {
      if (file.existsSync()) {
        final data = jsonDecode(file.readAsStringSync());
        if (data is Map<String, dynamic>) {
          return AppearanceSettings(
            dark: data['dark'] == true,
            collapsed: data['collapsed'] == true,
            overlayOpen: data['overlayOpen'] == true,
          );
        }
      }
    } on FormatException catch (error) {
      debugPrint('Повреждены настройки интерфейса: $error');
    } on FileSystemException catch (error) {
      debugPrint('Не удалось прочитать настройки интерфейса: $error');
    }
    return const AppearanceSettings();
  }

  void save(AppearanceSettings settings) {
    file.parent.createSync(recursive: true);
    final temp = File('${file.path}.$pid.tmp');
    temp.writeAsStringSync(
      jsonEncode({'dark': settings.dark, 'collapsed': settings.collapsed, 'overlayOpen': settings.overlayOpen}),
    );
    temp.renameSync(file.path);
  }
}
