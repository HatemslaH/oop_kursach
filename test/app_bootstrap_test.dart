import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:oop_kursach/config/app_config.dart';
import 'package:oop_kursach/data/app_bootstrap.dart';
import 'package:oop_kursach/data/app_database.dart';
import 'package:oop_kursach/domain/entities/military_commissariat.dart';

void main() {
  late Directory directory;
  late String path;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('commissariat_test_');
    path = '${directory.path}/test.db';
  });
  tearDown(() async {
    await directory.delete(recursive: true);
  });

  Future<AppBootstrap> open({bool seed = false}) =>
      AppBootstrap.create(AppConfig.fromDefines(dbPath: path, seedDatabase: seed));

  test('демо-данные загружаются в пустую базу только один раз', () async {
    final first = await open(seed: true);
    final count = first.registry.listEmployees().length;
    await first.dispose();
    expect(count, greaterThan(0));

    final second = await open(seed: true);
    addTearDown(second.dispose);
    expect(second.registry.listEmployees(), hasLength(count));
  });

  test('после загрузки распределение связано с объектами реестра и счётчики сохранены', () async {
    final first = await open(seed: true);
    final nextAssignmentId = first.store.nextAssignmentId;
    final nextConscriptId = first.store.nextConscriptId;
    await first.dispose();

    final second = await open();
    addTearDown(second.dispose);
    final store = second.store;
    final assignment = store.listAssignments().first;
    expect(assignment.conscript, same(store.findConscript(assignment.conscript.id)));
    expect(assignment.employee, same(store.findEmployee(assignment.employee.id)));
    expect(assignment.post, same(store.findPost(assignment.post.id)));
    expect(assignment.post.assignedCount, store.assignmentsAt(assignment.post.id).length);
    expect(store.nextAssignmentId, nextAssignmentId);
    expect(store.nextConscriptId, nextConscriptId);
  });

  test('демо-данные не заменяют единственную карточку после перезапуска', () async {
    final first = await open();
    first.store.saveMilitaryCommissariat(MilitaryCommissariat(name: 'Тест', address: 'Адрес', phone: '123'));
    await first.persistence.saveAll(first.store);
    await first.dispose();

    final second = await open(seed: true);
    addTearDown(second.dispose);
    final card = second.registry.getCard();
    expect([card.name, card.address, card.phone], ['Тест', 'Адрес', '123']);
    expect(second.registry.listEmployees(), isEmpty);
  });

  test('частично заполненная база без карточки не дополняется демо-данными', () async {
    final db = await AppDatabase.openFile(path);
    await db
        .into(db.unitRows)
        .insert(UnitRowsCompanion.insert(id: 1, number: '123', name: 'Часть', branch: 0, locality: 'Город'));
    await db.close();

    final app = await open(seed: true);
    addTearDown(app.dispose);
    expect(app.registry.listUnits().single.name, 'Часть');
    expect(app.registry.listEmployees(), isEmpty);
  });
}
