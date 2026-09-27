import 'package:flutter_test/flutter_test.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/criterion.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';
import 'support/test_registry.dart';

void main() {
  test('assign ByBranch без branch отклоняется', () {
    final registry = createTestRegistry();
    registry.addEmployee(
      lastName: 'E',
      firstName: 'E',
      middleName: '',
      birthDate: DateTime(1980, 1, 1),
      role: StaffRole.clerk,
      phone: '',
    );
    registry.addConscript(
      lastName: 'C',
      firstName: 'C',
      middleName: '',
      birthDate: DateTime(2004, 1, 1),
      address: '',
      education: '',
      specialtyCode: '',
    );
    final result = registry.assign(conscriptId: 1, employeeId: 1, orderNumber: '1', criterion: Criterion.byBranch);
    expect(result.success, isFalse);
  });

  test('нельзя удалить сотрудника указанного в распределении', () {
    final registry = createTestRegistry();
    registry.addEmployee(
      lastName: 'E',
      firstName: 'E',
      middleName: '',
      birthDate: DateTime(1980, 1, 1),
      role: StaffRole.clerk,
      phone: '',
    );
    registry.addDoctor(
      lastName: 'D',
      firstName: 'D',
      middleName: '',
      birthDate: DateTime(1970, 1, 1),
      specialty: DoctorSpecialty.therapist,
      yearsOfPractice: 1,
    );
    registry.addConscript(
      lastName: 'C',
      firstName: 'C',
      middleName: '',
      birthDate: DateTime(2004, 6, 1),
      address: '',
      education: '',
      specialtyCode: 'водитель',
    );
    registry.addUnit(number: '1', name: 'U', branch: ServiceBranch.groundForces, locality: 'X');
    registry.addPost(unitId: 1, postTitle: 'P', specialtyCode: 'водитель', acceptsMinorLimits: true, slotCount: 1);
    registry.registerExamination(
      conscriptId: 1,
      doctorId: 1,
      examDate: DateTime(2026, 1, 1),
      partialFitness: FitnessCategory.fit,
      conclusion: 'годен',
    );
    registry.assign(conscriptId: 1, employeeId: 1, orderNumber: '42', criterion: Criterion.bySpecialty);
    final remove = registry.removeEmployee(1);
    expect(remove.success, isFalse);
  });

  test('ServicePost accepts категорию Б только с флагом', () {
    final registry = createTestRegistry();
    registry.addUnit(number: '1', name: 'U', branch: ServiceBranch.groundForces, locality: 'X');
    registry.addPost(unitId: 1, postTitle: 'P', specialtyCode: 'x', acceptsMinorLimits: false, slotCount: 1);
    final post = registry.allPosts().first;
    expect(post.accepts(FitnessCategory.minorLimits), isFalse);
    expect(post.accepts(FitnessCategory.fit), isTrue);
  });

  test('призывник examined после осмотра', () {
    final registry = createTestRegistry();
    registry.addDoctor(
      lastName: 'D',
      firstName: 'D',
      middleName: '',
      birthDate: DateTime(1970, 1, 1),
      specialty: DoctorSpecialty.therapist,
      yearsOfPractice: 1,
    );
    registry.addConscript(
      lastName: 'C',
      firstName: 'C',
      middleName: '',
      birthDate: DateTime(2004, 6, 1),
      address: '',
      education: '',
      specialtyCode: '',
    );
    registry.registerExamination(
      conscriptId: 1,
      doctorId: 1,
      examDate: DateTime(2026, 1, 1),
      partialFitness: FitnessCategory.limited,
      conclusion: 'в',
    );
    expect(registry.listConscripts().first.status, ConscriptStatus.examined);
    expect(registry.listConscripts().first.isEligibleForAssignment(), isFalse);
  });
}
