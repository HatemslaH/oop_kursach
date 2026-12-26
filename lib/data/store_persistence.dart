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

  static const _seqKeys = ['employee', 'doctor', 'conscript', 'unit', 'post', 'examination', 'assignment'];

  /// Возвращает true, если в базе уже были данные.
  Future<bool> loadInto(DataStore store) async {
    final commRows = await _db.select(_db.commissariatRows).get();
    MilitaryCommissariat commissariat;
    if (commRows.isEmpty) {
      commissariat = store.getMilitaryCommissariat();
    } else {
      final row = commRows.first;
      commissariat = MilitaryCommissariat(name: row.name, address: row.address, phone: row.phone);
    }

    final employees = (await _db.select(_db.employeeRows).get())
        .map(
          (r) => Employee(
            id: r.id,
            lastName: r.lastName,
            firstName: r.firstName,
            middleName: r.middleName,
            birthDate: r.birthDate,
            role: StaffRole.values[r.role],
            phone: r.phone,
          ),
        )
        .toList();

    final doctors = (await _db.select(_db.doctorRows).get())
        .map(
          (r) => Doctor(
            id: r.id,
            lastName: r.lastName,
            firstName: r.firstName,
            middleName: r.middleName,
            birthDate: r.birthDate,
            specialty: DoctorSpecialty.values[r.specialty],
            yearsOfPractice: r.yearsOfPractice,
          ),
        )
        .toList();

    final conscripts = (await _db.select(_db.conscriptRows).get())
        .map(
          (r) => Conscript(
            id: r.id,
            lastName: r.lastName,
            firstName: r.firstName,
            middleName: r.middleName,
            birthDate: r.birthDate,
            address: r.address,
            education: r.education,
            specialtyCode: r.specialtyCode,
            fitness: r.fitness == null ? null : FitnessCategory.values[r.fitness!],
            status: ConscriptStatus.values[r.status],
          ),
        )
        .toList();

    final units = (await _db.select(_db.unitRows).get())
        .map(
          (r) => MilitaryUnit(
            id: r.id,
            number: r.number,
            name: r.name,
            branch: ServiceBranch.values[r.branch],
            locality: r.locality,
          ),
        )
        .toList();

    final posts = (await _db.select(_db.postRows).get())
        .map(
          (r) => ServicePost(
            id: r.id,
            unitId: r.unitId,
            postTitle: r.postTitle,
            specialtyCode: r.specialtyCode,
            acceptsMinorLimits: r.acceptsMinorLimits,
            slotCount: r.slotCount,
          ),
        )
        .toList();

    final conscriptById = {for (final c in conscripts) c.id: c};
    final doctorById = {for (final d in doctors) d.id: d};
    final postById = {for (final p in posts) p.id: p};
    final employeeById = {for (final e in employees) e.id: e};

    final examinations = (await _db.select(_db.examinationRows).get())
        .map(
          (r) => Examination(
            id: r.id,
            conscript: conscriptById[r.conscriptId]!,
            doctor: doctorById[r.doctorId]!,
            examDate: r.examDate,
            partialFitness: FitnessCategory.values[r.partialFitness],
            conclusion: r.conclusion,
          ),
        )
        .toList();

    final assignments = (await _db.select(_db.assignmentRows).get())
        .map(
          (r) => Assignment(
            id: r.id,
            conscript: conscriptById[r.conscriptId]!,
            post: postById[r.postId]!,
            employee: employeeById[r.employeeId]!,
            assignedOn: r.assignedOn,
            orderNumber: r.orderNumber,
          ),
        )
        .toList();

    final seq = await _readSequences();

    store.replaceAll(
      commissariat: commissariat,
      employees: employees,
      doctors: doctors,
      conscripts: conscripts,
      units: units,
      posts: posts,
      examinations: examinations,
      assignments: assignments,
      nextEmployeeId: seq['employee'] ?? 1,
      nextDoctorId: seq['doctor'] ?? 1,
      nextConscriptId: seq['conscript'] ?? 1,
      nextUnitId: seq['unit'] ?? 1,
      nextPostId: seq['post'] ?? 1,
      nextExaminationId: seq['examination'] ?? 1,
      nextAssignmentId: seq['assignment'] ?? 1,
    );

    return commRows.isNotEmpty ||
        employees.isNotEmpty ||
        doctors.isNotEmpty ||
        conscripts.isNotEmpty ||
        units.isNotEmpty ||
        posts.isNotEmpty ||
        examinations.isNotEmpty ||
        assignments.isNotEmpty ||
        seq.isNotEmpty;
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

      for (final e in store.listEmployees()) {
        await _db
            .into(_db.employeeRows)
            .insert(
              EmployeeRowsCompanion.insert(
                id: e.id,
                lastName: e.lastName,
                firstName: e.firstName,
                middleName: e.middleName,
                birthDate: e.birthDate,
                role: e.role.index,
                phone: e.phone,
              ),
            );
      }
      for (final d in store.listDoctors()) {
        await _db
            .into(_db.doctorRows)
            .insert(
              DoctorRowsCompanion.insert(
                id: d.id,
                lastName: d.lastName,
                firstName: d.firstName,
                middleName: d.middleName,
                birthDate: d.birthDate,
                specialty: d.specialty.index,
                yearsOfPractice: d.yearsOfPractice,
              ),
            );
      }
      for (final c in store.listConscripts()) {
        await _db
            .into(_db.conscriptRows)
            .insert(
              ConscriptRowsCompanion.insert(
                id: c.id,
                lastName: c.lastName,
                firstName: c.firstName,
                middleName: c.middleName,
                birthDate: c.birthDate,
                address: c.address,
                education: c.education,
                specialtyCode: c.specialtyCode,
                fitness: Value(c.fitness?.index),
                status: c.status.index,
              ),
            );
      }
      for (final u in store.listUnits()) {
        await _db
            .into(_db.unitRows)
            .insert(
              UnitRowsCompanion.insert(
                id: u.id,
                number: u.number,
                name: u.name,
                branch: u.branch.index,
                locality: u.locality,
              ),
            );
      }
      for (final p in store.listPosts()) {
        await _db
            .into(_db.postRows)
            .insert(
              PostRowsCompanion.insert(
                id: p.id,
                unitId: p.unitId,
                postTitle: p.postTitle,
                specialtyCode: p.specialtyCode,
                acceptsMinorLimits: p.acceptsMinorLimits,
                slotCount: p.slotCount,
              ),
            );
      }
      for (final ex in store.listExaminations()) {
        await _db
            .into(_db.examinationRows)
            .insert(
              ExaminationRowsCompanion.insert(
                id: ex.id,
                conscriptId: ex.conscript.id,
                doctorId: ex.doctor.id,
                examDate: ex.examDate,
                partialFitness: ex.partialFitness.index,
                conclusion: ex.conclusion,
              ),
            );
      }
      for (final a in store.listAssignments()) {
        await _db
            .into(_db.assignmentRows)
            .insert(
              AssignmentRowsCompanion.insert(
                id: a.id,
                conscriptId: a.conscript.id,
                postId: a.post.id,
                employeeId: a.employee.id,
                assignedOn: a.assignedOn,
                orderNumber: a.orderNumber,
              ),
            );
      }

      await _writeSequences(store);
    });
  }

  Future<Map<String, int>> _readSequences() async {
    final rows = await _db.select(_db.idSequenceRows).get();
    return {for (final r in rows) r.key: r.nextId};
  }

  Future<void> _writeSequences(DataStore store) async {
    final map = {
      'employee': store.nextEmployeeId,
      'doctor': store.nextDoctorId,
      'conscript': store.nextConscriptId,
      'unit': store.nextUnitId,
      'post': store.nextPostId,
      'examination': store.nextExaminationId,
      'assignment': store.nextAssignmentId,
    };
    for (final key in _seqKeys) {
      await _db.into(_db.idSequenceRows).insert(IdSequenceRowsCompanion.insert(key: key, nextId: map[key]!));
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
