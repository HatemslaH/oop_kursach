import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_bootstrap.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/appearance_settings.dart';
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
  runApp(CommissariatApp(bootstrap: bootstrap, appearanceStore: AppearanceStore.forCurrentUser()));
}

class CommissariatApp extends StatelessWidget {
  const CommissariatApp({super.key, required this.bootstrap, required this.appearanceStore});
  final AppearanceStore appearanceStore;

  final AppBootstrap bootstrap;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Военкомат',
    debugShowCheckedModeBanner: false,
    theme: commissariatTheme,
    home: MainWindow(registry: bootstrap.registry, appearanceStore: appearanceStore),
  );
}
