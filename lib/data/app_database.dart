import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class CommissariatRows extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get address => text()();
  TextColumn get phone => text()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class EmployeeRows extends Table {
  IntColumn get id => integer()();
  TextColumn get lastName => text()();
  TextColumn get firstName => text()();
  TextColumn get middleName => text()();
  DateTimeColumn get birthDate => dateTime()();
  IntColumn get role => integer()();
  TextColumn get phone => text()();
}

class DoctorRows extends Table {
  IntColumn get id => integer()();
  TextColumn get lastName => text()();
  TextColumn get firstName => text()();
  TextColumn get middleName => text()();
  DateTimeColumn get birthDate => dateTime()();
  IntColumn get specialty => integer()();
  IntColumn get yearsOfPractice => integer()();
}

class ConscriptRows extends Table {
  IntColumn get id => integer()();
  TextColumn get lastName => text()();
  TextColumn get firstName => text()();
  TextColumn get middleName => text()();
  DateTimeColumn get birthDate => dateTime()();
  TextColumn get address => text()();
  TextColumn get education => text()();
  TextColumn get specialtyCode => text()();
  IntColumn get fitness => integer().nullable()();
  IntColumn get status => integer()();
}

class UnitRows extends Table {
  IntColumn get id => integer()();
  TextColumn get number => text()();
  TextColumn get name => text()();
  IntColumn get branch => integer()();
  TextColumn get locality => text()();
}

class PostRows extends Table {
  IntColumn get id => integer()();
  IntColumn get unitId => integer()();
  TextColumn get postTitle => text()();
  TextColumn get specialtyCode => text()();
  BoolColumn get acceptsMinorLimits => boolean()();
  IntColumn get slotCount => integer()();
}

class ExaminationRows extends Table {
  IntColumn get id => integer()();
  IntColumn get conscriptId => integer()();
  IntColumn get doctorId => integer()();
  DateTimeColumn get examDate => dateTime()();
  IntColumn get partialFitness => integer()();
  TextColumn get conclusion => text()();

  @override
  List<Set<Column<Object>>>? get uniqueKeys => [
    {conscriptId, doctorId},
  ];
}

class AssignmentRows extends Table {
  IntColumn get id => integer()();
  IntColumn get conscriptId => integer()();
  IntColumn get postId => integer()();
  IntColumn get employeeId => integer()();
  DateTimeColumn get assignedOn => dateTime()();
  TextColumn get orderNumber => text()();
}

class IdSequenceRows extends Table {
  TextColumn get key => text()();
  IntColumn get nextId => integer()();

  @override
  Set<Column<Object>>? get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    CommissariatRows,
    EmployeeRows,
    DoctorRows,
    ConscriptRows,
    UnitRows,
    PostRows,
    ExaminationRows,
    AssignmentRows,
    IdSequenceRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(File file) : super(NativeDatabase(file));

  AppDatabase.memory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  static Future<AppDatabase> openFile(String dbPath) async {
    final file = File(dbPath);
    final dir = file.parent;
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return AppDatabase(file);
  }
}

String defaultDbPath() => p.join('.data', 'commissariat.db');
