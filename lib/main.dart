import 'package:flutter/material.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_bootstrap.dart';
import 'package:oop_kursach/ui/main_window.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig config;
  try {
    config = await AppConfig.load();
  } catch (_) {
    config = AppConfig.fromDefines(seedDatabase: true);
  }
  final bootstrap = await AppBootstrap.create(config);
  runApp(CommissariatApp(bootstrap: bootstrap));
}

class CommissariatApp extends StatelessWidget {
  const CommissariatApp({super.key, required this.bootstrap});

  final AppBootstrap bootstrap;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Военкомат',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green.shade800), useMaterial3: true),
    home: MainWindow(registry: bootstrap.registry),
  );
}
