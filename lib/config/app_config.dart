import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:oop_kursach/data/app_database.dart';

class AppConfig {
  AppConfig({required this.dbPath, required this.clearDatabaseOnStart, required this.seedDatabase});

  final String dbPath;
  final bool clearDatabaseOnStart;
  final bool seedDatabase;

  static Future<AppConfig> load({String fileName = '.env'}) async {
    await dotenv.load(fileName: fileName);
    return AppConfig(
      dbPath: dotenv.env['DB_PATH'] ?? defaultDbPath(),
      clearDatabaseOnStart: _parseBool(dotenv.env['CLEAR_DATABASE_ON_START']),
      seedDatabase: _parseBool(dotenv.env['SEED_DATABASE']),
    );
  }

  static AppConfig fromDefines({String? dbPath, bool clearDatabaseOnStart = false, bool seedDatabase = false}) => AppConfig(
      dbPath: dbPath ?? defaultDbPath(),
      clearDatabaseOnStart: clearDatabaseOnStart,
      seedDatabase: seedDatabase,
    );

  static bool _parseBool(String? value) {
    if (value == null) {
      return false;
    }
    final normalized = value.toLowerCase().trim();
    return normalized == 'true' || normalized == '1' || normalized == 'yes';
  }
}
