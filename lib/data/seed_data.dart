import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';

/// Демо-данные для проверки сценариев (Иванов, водитель, категория Б).
Future<void> seedDatabase(CommissariatRegistry registry) async {
  registry.updateCard(
    name: 'Военный комиссариат Центрального района',
    address: 'г. Санкт-Петербург, ул. Примерная, 1',
    phone: '+7 (812) 000-00-00',
  );

  registry.addEmployee(
    lastName: 'Петров',
    firstName: 'Сергей',
    middleName: 'Иванович',
    birthDate: DateTime(1980, 5, 10),
    role: StaffRole.inspector,
    phone: '+7 900 111-22-33',
  );

  registry.addDoctor(
    lastName: 'Сидорова',
    firstName: 'Анна',
    middleName: 'Петровна',
    birthDate: DateTime(1975, 3, 15),
    specialty: DoctorSpecialty.therapist,
    yearsOfPractice: 12,
  );
  registry.addDoctor(
    lastName: 'Козлов',
    firstName: 'Дмитрий',
    middleName: '',
    birthDate: DateTime(1978, 8, 20),
    specialty: DoctorSpecialty.surgeon,
    yearsOfPractice: 15,
  );

  registry.addConscript(
    lastName: 'Иванов',
    firstName: 'Алексей',
    middleName: 'Сергеевич',
    birthDate: DateTime(2004, 1, 12),
    address: 'г. Санкт-Петербург, пр. Невский, 10',
    education: 'Среднее общее',
    specialtyCode: 'водитель',
  );

  registry.addUnit(number: '12345', name: 'Учебная часть', branch: ServiceBranch.groundForces, locality: 'Мурино');
  final unitId = registry.listUnits().first.id;

  registry.addPost(
    unitId: unitId,
    postTitle: 'Водитель',
    specialtyCode: 'водитель',
    acceptsMinorLimits: true,
    slotCount: 2,
  );
  registry.addPost(
    unitId: unitId,
    postTitle: 'Стрелок',
    specialtyCode: 'стрелок',
    acceptsMinorLimits: false,
    slotCount: 1,
  );

  final conscriptId = registry.listConscripts().first.id;
  final therapistId = registry.listDoctors().firstWhere((d) => d.specialty == DoctorSpecialty.therapist).id;
  final surgeonId = registry.listDoctors().firstWhere((d) => d.specialty == DoctorSpecialty.surgeon).id;

  registry.registerExamination(
    conscriptId: conscriptId,
    doctorId: therapistId,
    examDate: DateTime(2026, 9, 1),
    partialFitness: FitnessCategory.minorLimits,
    conclusion: 'Ограниченно годен по состоянию здоровья.',
  );
  registry.registerExamination(
    conscriptId: conscriptId,
    doctorId: surgeonId,
    examDate: DateTime(2026, 9, 2),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Годен без ограничений.',
  );
}
