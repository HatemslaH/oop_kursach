import 'package:drift/drift.dart';
import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/data/app_database.dart';
import 'package:oop_kursach/domain/entities/assignment.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/entities/military_commissariat.dart';
import 'package:oop_kursach/domain/entities/military_unit.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';

class StorePersistence {
  StorePersistence({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  /// Возвращает true, если в базе уже были данные.
  Future<bool> loadInto(DataStore store) async {
    final commissariatRows = await _db.select(_db.commissariatRows).get();
    MilitaryCommissariat commissariat;
    if (commissariatRows.isEmpty) {
      commissariat = store.getMilitaryCommissariat();
    } else {
      final row = commissariatRows.first;
      commissariat = MilitaryCommissariat(name: row.name, address: row.address, phone: row.phone);
    }

    final employees = [
      for (final row in await _db.select(_db.employeeRows).get())
        Employee(
          id: row.id,
          lastName: row.lastName,
          firstName: row.firstName,
          middleName: row.middleName,
          birthDate: row.birthDate,
          role: StaffRole.values[row.role],
          phone: row.phone,
        ),
    ];

    final doctors = [
      for (final row in await _db.select(_db.doctorRows).get())
        Doctor(
          id: row.id,
          lastName: row.lastName,
          firstName: row.firstName,
          middleName: row.middleName,
          birthDate: row.birthDate,
          specialty: DoctorSpecialty.values[row.specialty],
          yearsOfPractice: row.yearsOfPractice,
        ),
    ];

    final conscripts = [
      for (final row in await _db.select(_db.conscriptRows).get())
        Conscript(
          id: row.id,
          lastName: row.lastName,
          firstName: row.firstName,
          middleName: row.middleName,
          birthDate: row.birthDate,
          address: row.address,
          education: row.education,
          specialtyCode: row.specialtyCode,
          fitness: row.fitness == null ? null : FitnessCategory.values[row.fitness!],
          status: ConscriptStatus.values[row.status],
        ),
    ];

    final units = [
      for (final row in await _db.select(_db.unitRows).get())
        MilitaryUnit(
          id: row.id,
          number: row.number,
          name: row.name,
          branch: ServiceBranch.values[row.branch],
          locality: row.locality,
        ),
    ];

    final posts = [
      for (final row in await _db.select(_db.postRows).get())
        ServicePost(
          id: row.id,
          unitId: row.unitId,
          postTitle: row.postTitle,
          specialtyCode: row.specialtyCode,
          acceptsMinorLimits: row.acceptsMinorLimits,
          slotCount: row.slotCount,
        ),
    ];

    // Осмотры и распределения должны ссылаться на те же объекты, что и списки реестра.
    final conscriptById = {for (final conscript in conscripts) conscript.id: conscript};
    final doctorById = {for (final doctor in doctors) doctor.id: doctor};
    final postById = {for (final post in posts) post.id: post};
    final employeeById = {for (final employee in employees) employee.id: employee};

    final examinations = [
      for (final row in await _db.select(_db.examinationRows).get())
        Examination(
          id: row.id,
          conscript: conscriptById[row.conscriptId]!,
          doctor: doctorById[row.doctorId]!,
          examDate: row.examDate,
          partialFitness: FitnessCategory.values[row.partialFitness],
          conclusion: row.conclusion,
        ),
    ];

    final assignments = [
      for (final row in await _db.select(_db.assignmentRows).get())
        Assignment(
          id: row.id,
          conscript: conscriptById[row.conscriptId]!,
          post: postById[row.postId]!,
          employee: employeeById[row.employeeId]!,
          assignedOn: row.assignedOn,
          orderNumber: row.orderNumber,
        ),
    ];

    final sequences = await _readSequences();

    store.replaceAll(
      commissariat: commissariat,
      employees: employees,
      doctors: doctors,
      conscripts: conscripts,
      units: units,
      posts: posts,
      examinations: examinations,
      assignments: assignments,
      nextEmployeeId: sequences['employee'] ?? 1,
      nextDoctorId: sequences['doctor'] ?? 1,
      nextConscriptId: sequences['conscript'] ?? 1,
      nextUnitId: sequences['unit'] ?? 1,
      nextPostId: sequences['post'] ?? 1,
      nextExaminationId: sequences['examination'] ?? 1,
      nextAssignmentId: sequences['assignment'] ?? 1,
    );

    return commissariatRows.isNotEmpty ||
        employees.isNotEmpty ||
        doctors.isNotEmpty ||
        conscripts.isNotEmpty ||
        units.isNotEmpty ||
        posts.isNotEmpty ||
        examinations.isNotEmpty ||
        assignments.isNotEmpty ||
        sequences.isNotEmpty;
  }

  Future<void> saveAll(DataStore store) async {
    await _db.transaction(() async {
      await _db.delete(_db.commissariatRows).go();
      await _db.delete(_db.employeeRows).go();
      await _db.delete(_db.doctorRows).go();
      await _db.delete(_db.conscriptRows).go();
      await _db.delete(_db.unitRows).go();
      await _db.delete(_db.postRows).go();
      await _db.delete(_db.examinationRows).go();
      await _db.delete(_db.assignmentRows).go();
      await _db.delete(_db.idSequenceRows).go();

      final card = store.getMilitaryCommissariat();
      await _db
          .into(_db.commissariatRows)
          .insert(
            CommissariatRowsCompanion.insert(
              id: const Value(1),
              name: card.name,
              address: card.address,
              phone: card.phone,
            ),
          );

      for (final employee in store.listEmployees()) {
        await _db
            .into(_db.employeeRows)
            .insert(
              EmployeeRowsCompanion.insert(
                id: employee.id,
                lastName: employee.lastName,
                firstName: employee.firstName,
                middleName: employee.middleName,
                birthDate: employee.birthDate,
                role: employee.role.index,
                phone: employee.phone,
              ),
            );
      }

      for (final doctor in store.listDoctors()) {
        await _db
            .into(_db.doctorRows)
            .insert(
              DoctorRowsCompanion.insert(
                id: doctor.id,
                lastName: doctor.lastName,
                firstName: doctor.firstName,
                middleName: doctor.middleName,
                birthDate: doctor.birthDate,
                specialty: doctor.specialty.index,
                yearsOfPractice: doctor.yearsOfPractice,
              ),
            );
      }

      for (final conscript in store.listConscripts()) {
        await _db
            .into(_db.conscriptRows)
            .insert(
              ConscriptRowsCompanion.insert(
                id: conscript.id,
                lastName: conscript.lastName,
                firstName: conscript.firstName,
                middleName: conscript.middleName,
                birthDate: conscript.birthDate,
                address: conscript.address,
                education: conscript.education,
                specialtyCode: conscript.specialtyCode,
                fitness: Value(conscript.fitness?.index),
                status: conscript.status.index,
              ),
            );
      }

      for (final unit in store.listUnits()) {
        await _db
            .into(_db.unitRows)
            .insert(
              UnitRowsCompanion.insert(
                id: unit.id,
                number: unit.number,
                name: unit.name,
                branch: unit.branch.index,
                locality: unit.locality,
              ),
            );
      }

      for (final post in store.listPosts()) {
        await _db
            .into(_db.postRows)
            .insert(
              PostRowsCompanion.insert(
                id: post.id,
                unitId: post.unitId,
                postTitle: post.postTitle,
                specialtyCode: post.specialtyCode,
                acceptsMinorLimits: post.acceptsMinorLimits,
                slotCount: post.slotCount,
              ),
            );
      }

      for (final examination in store.listExaminations()) {
        await _db
            .into(_db.examinationRows)
            .insert(
              ExaminationRowsCompanion.insert(
                id: examination.id,
                conscriptId: examination.conscript.id,
                doctorId: examination.doctor.id,
                examDate: examination.examDate,
                partialFitness: examination.partialFitness.index,
                conclusion: examination.conclusion,
              ),
            );
      }

      for (final assignment in store.listAssignments()) {
        await _db
            .into(_db.assignmentRows)
            .insert(
              AssignmentRowsCompanion.insert(
                id: assignment.id,
                conscriptId: assignment.conscript.id,
                postId: assignment.post.id,
                employeeId: assignment.employee.id,
                assignedOn: assignment.assignedOn,
                orderNumber: assignment.orderNumber,
              ),
            );
      }

      await _writeSequences(store);
    });
  }

  Future<Map<String, int>> _readSequences() async {
    final rows = await _db.select(_db.idSequenceRows).get();
    return {for (final row in rows) row.key: row.nextId};
  }

  Future<void> _writeSequences(DataStore store) async {
    final sequences = {
      'employee': store.nextEmployeeId,
      'doctor': store.nextDoctorId,
      'conscript': store.nextConscriptId,
      'unit': store.nextUnitId,
      'post': store.nextPostId,
      'examination': store.nextExaminationId,
      'assignment': store.nextAssignmentId,
    };
    for (final entry in sequences.entries) {
      await _db.into(_db.idSequenceRows).insert(IdSequenceRowsCompanion.insert(key: entry.key, nextId: entry.value));
    }
  }

  Future<void> wipeDatabase() async {
    await _db.transaction(() async {
      for (final table in _db.allTables) {
        await _db.delete(table).go();
      }
    });
  }
}
