import 'dart:io';

import 'package:oop_kursach/application/assignment_service.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/medical_board.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_database.dart';
import 'package:oop_kursach/data/seed_data.dart';
import 'package:oop_kursach/data/store_persistence.dart';

class AppBootstrap {
  AppBootstrap({required this.store, required this.registry, required this.persistence, required this.database});

  final DataStore store;
  final CommissariatRegistry registry;
  final StorePersistence persistence;
  final AppDatabase database;

  static Future<AppBootstrap> create(AppConfig config) async {
    final file = File(config.dbPath);
    if (config.clearDatabaseOnStart && file.existsSync()) {
      try {
        await file.delete();
      } catch (_) {
        final wipeDb = await AppDatabase.openFile(config.dbPath);
        await StorePersistence(database: wipeDb).wipeDatabase();
        await wipeDb.close();
      }
    }

    final database = await AppDatabase.openFile(config.dbPath);
    final persistence = StorePersistence(database: database);
    final store = DataStore();
    await persistence.loadInto(store);

    final medicalBoard = MedicalBoard(store: store);
    final assignmentService = AssignmentService(store: store);
    final registry = CommissariatRegistry(
      store: store,
      medicalBoard: medicalBoard,
      assignmentService: assignmentService,
    );

    if (config.seedDatabase && store.listEmployees().isEmpty && store.listConscripts().isEmpty) {
      await seedDatabase(registry);
      await persistence.saveAll(store);
    }

    registry.onDataChanged = () {
      persistence.saveAll(store);
    };

    return AppBootstrap(store: store, registry: registry, persistence: persistence, database: database);
  }

  Future<void> dispose() async {
    await database.close();
  }
}
