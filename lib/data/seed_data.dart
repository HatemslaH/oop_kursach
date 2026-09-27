import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/enums/criterion.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';

/// Демо-данные для проверки сценариев курсового проекта.
Future<void> seedDatabase(CommissariatRegistry registry) async {
  registry.updateCard(
    name: 'Военный комиссариат Центрального района',
    address: 'г. Санкт-Петербург, ул. Примерная, 1',
    phone: '+7 (812) 000-00-00',
  );

  registry.addEmployee(
    lastName: 'Волков',
    firstName: 'Игорь',
    middleName: 'Андреевич',
    birthDate: DateTime(1972, 2, 14),
    role: StaffRole.commissar,
    phone: '+7 900 100-00-01',
  );
  registry.addEmployee(
    lastName: 'Морозова',
    firstName: 'Елена',
    middleName: 'Викторовна',
    birthDate: DateTime(1982, 7, 3),
    role: StaffRole.sectionChief,
    phone: '+7 900 100-00-02',
  );
  registry.addEmployee(
    lastName: 'Петров',
    firstName: 'Сергей',
    middleName: 'Иванович',
    birthDate: DateTime(1980, 5, 10),
    role: StaffRole.inspector,
    phone: '+7 900 111-22-33',
  );
  registry.addEmployee(
    lastName: 'Кузнецова',
    firstName: 'Ольга',
    middleName: 'Павловна',
    birthDate: DateTime(1990, 11, 28),
    role: StaffRole.clerk,
    phone: '+7 900 100-00-04',
  );

  final doctorSpecs = <({String ln, String fn, String mn, DateTime bd, DoctorSpecialty spec, int years})>[
    (ln: 'Сидорова', fn: 'Анна', mn: 'Петровна', bd: DateTime(1975, 3, 15), spec: DoctorSpecialty.therapist, years: 12),
    (ln: 'Козлов', fn: 'Дмитрий', mn: '', bd: DateTime(1978, 8, 20), spec: DoctorSpecialty.surgeon, years: 15),
    (
      ln: 'Лебедев',
      fn: 'Максим',
      mn: 'Олегович',
      bd: DateTime(1981, 1, 9),
      spec: DoctorSpecialty.neurologist,
      years: 9,
    ),
    (
      ln: 'Фёдорова',
      fn: 'Мария',
      mn: 'Сергеевна',
      bd: DateTime(1979, 6, 30),
      spec: DoctorSpecialty.psychiatrist,
      years: 11,
    ),
    (
      ln: 'Новиков',
      fn: 'Павел',
      mn: 'Ильич',
      bd: DateTime(1983, 12, 5),
      spec: DoctorSpecialty.ophthalmologist,
      years: 7,
    ),
    (ln: 'Орлова', fn: 'Татьяна', mn: '', bd: DateTime(1976, 4, 18), spec: DoctorSpecialty.otolaryngologist, years: 14),
    (ln: 'Громов', fn: 'Артём', mn: 'Николаевич', bd: DateTime(1985, 9, 22), spec: DoctorSpecialty.dentist, years: 6),
  ];
  for (final d in doctorSpecs) {
    registry.addDoctor(
      lastName: d.ln,
      firstName: d.fn,
      middleName: d.mn,
      birthDate: d.bd,
      specialty: d.spec,
      yearsOfPractice: d.years,
    );
  }

  registry.addConscript(
    lastName: 'Смирнов',
    firstName: 'Никита',
    middleName: 'Александрович',
    birthDate: DateTime(2004, 3, 8),
    address: 'г. Санкт-Петербург, ул. Садовая, 5',
    education: 'Среднее общее',
    specialtyCode: '',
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

  registry.addConscript(
    lastName: 'Попов',
    firstName: 'Денис',
    middleName: 'Игоревич',
    birthDate: DateTime(2003, 10, 2),
    address: 'г. Колпино, ул. Труда, 2',
    education: 'Среднее профессиональное',
    specialtyCode: 'радиотелеграфист',
  );

  registry.addConscript(
    lastName: 'Васильев',
    firstName: 'Роман',
    middleName: 'Евгеньевич',
    birthDate: DateTime(2004, 5, 19),
    address: 'г. Пушкин, ул. Ленина, 44',
    education: 'Среднее общее',
    specialtyCode: 'стрелок',
  );

  registry.addConscript(
    lastName: 'Соколов',
    firstName: 'Кирилл',
    middleName: 'Андреевич',
    birthDate: DateTime(2004, 8, 7),
    address: 'г. Санкт-Петербург, ул. Большая, 3',
    education: 'Среднее общее',
    specialtyCode: 'водитель',
  );

  registry.addConscript(
    lastName: 'Медведев',
    firstName: 'Глеб',
    middleName: 'Олегович',
    birthDate: DateTime(2003, 12, 25),
    address: 'г. Кронштадт, пр. Ленина, 1',
    education: 'Высшее',
    specialtyCode: 'связист',
  );

  registry.addUnit(number: '12345', name: 'Учебная часть СВ', branch: ServiceBranch.groundForces, locality: 'Мурино');
  registry.addUnit(
    number: '67890',
    name: 'Авиационная база',
    branch: ServiceBranch.aerospaceForces,
    locality: 'Пушкин',
  );
  registry.addUnit(number: '11223', name: 'Корабельная часть', branch: ServiceBranch.navy, locality: 'Кронштадт');
  registry.addUnit(
    number: '44556',
    name: 'Ракетная дивизия',
    branch: ServiceBranch.strategicRocketForces,
    locality: 'Луга',
  );
  registry.addUnit(number: '77889', name: 'Десантный полк', branch: ServiceBranch.airborne, locality: 'Псков');

  final unitGround = registry.listUnits().firstWhere((u) => u.branch == ServiceBranch.groundForces).id;
  final unitVks = registry.listUnits().firstWhere((u) => u.branch == ServiceBranch.aerospaceForces).id;
  final unitNavy = registry.listUnits().firstWhere((u) => u.branch == ServiceBranch.navy).id;
  final unitRvsn = registry.listUnits().firstWhere((u) => u.branch == ServiceBranch.strategicRocketForces).id;
  final unitVdv = registry.listUnits().firstWhere((u) => u.branch == ServiceBranch.airborne).id;

  registry.addPost(
    unitId: unitGround,
    postTitle: 'Водитель',
    specialtyCode: 'водитель',
    acceptsMinorLimits: true,
    slotCount: 3,
  );
  registry.addPost(
    unitId: unitGround,
    postTitle: 'Стрелок',
    specialtyCode: 'стрелок',
    acceptsMinorLimits: false,
    slotCount: 2,
  );
  registry.addPost(
    unitId: unitGround,
    postTitle: 'Связист',
    specialtyCode: 'связист',
    acceptsMinorLimits: true,
    slotCount: 1,
  );
  registry.addPost(
    unitId: unitVks,
    postTitle: 'Техник ВС',
    specialtyCode: 'техник',
    acceptsMinorLimits: false,
    slotCount: 2,
  );
  registry.addPost(
    unitId: unitVks,
    postTitle: 'Радист',
    specialtyCode: 'радиотелеграфист',
    acceptsMinorLimits: true,
    slotCount: 2,
  );
  registry.addPost(
    unitId: unitNavy,
    postTitle: 'Матрос',
    specialtyCode: 'матрос',
    acceptsMinorLimits: false,
    slotCount: 4,
  );
  registry.addPost(
    unitId: unitRvsn,
    postTitle: 'Оператор',
    specialtyCode: 'оператор',
    acceptsMinorLimits: false,
    slotCount: 1,
  );
  registry.addPost(
    unitId: unitVdv,
    postTitle: 'Десантник',
    specialtyCode: 'десантник',
    acceptsMinorLimits: true,
    slotCount: 2,
  );

  final therapistId = _doctorId(registry, DoctorSpecialty.therapist);
  final surgeonId = _doctorId(registry, DoctorSpecialty.surgeon);
  final neurologistId = _doctorId(registry, DoctorSpecialty.neurologist);
  final psychiatristId = _doctorId(registry, DoctorSpecialty.psychiatrist);

  final ivanovId = _conscriptId(registry, 'Иванов');
  final popovId = _conscriptId(registry, 'Попов');
  final vasilyevId = _conscriptId(registry, 'Васильев');
  final sokolovId = _conscriptId(registry, 'Соколов');
  final medvedevId = _conscriptId(registry, 'Медведев');

  registry.registerExamination(
    conscriptId: ivanovId,
    doctorId: therapistId,
    examDate: DateTime(2026, 9, 1),
    partialFitness: FitnessCategory.minorLimits,
    conclusion: 'Ограниченно годен по состоянию здоровья.',
  );
  registry.registerExamination(
    conscriptId: ivanovId,
    doctorId: surgeonId,
    examDate: DateTime(2026, 9, 2),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Годен без ограничений.',
  );

  registry.registerExamination(
    conscriptId: popovId,
    doctorId: therapistId,
    examDate: DateTime(2026, 8, 10),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Годен к военной службе.',
  );
  registry.registerExamination(
    conscriptId: popovId,
    doctorId: neurologistId,
    examDate: DateTime(2026, 8, 11),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Неврологических отклонений нет.',
  );

  registry.registerExamination(
    conscriptId: vasilyevId,
    doctorId: therapistId,
    examDate: DateTime(2026, 7, 5),
    partialFitness: FitnessCategory.limited,
    conclusion: 'Ограниченно годен (категория В).',
  );
  registry.registerExamination(
    conscriptId: vasilyevId,
    doctorId: psychiatristId,
    examDate: DateTime(2026, 7, 6),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Психически здоров.',
  );

  registry.registerExamination(
    conscriptId: medvedevId,
    doctorId: therapistId,
    examDate: DateTime(2026, 6, 1),
    partialFitness: FitnessCategory.unfit,
    conclusion: 'Не годен к военной службе.',
  );

  final inspectorId = registry.listEmployees().firstWhere((e) => e.role == StaffRole.inspector).id;

  registry.assign(
    conscriptId: ivanovId,
    employeeId: inspectorId,
    orderNumber: 'П-101/2026',
    criterion: Criterion.bySpecialty,
  );

  registry.registerExamination(
    conscriptId: sokolovId,
    doctorId: therapistId,
    examDate: DateTime(2026, 9, 15),
    partialFitness: FitnessCategory.fit,
    conclusion: 'Годен, ожидает распределения.',
  );
}

int _doctorId(CommissariatRegistry registry, DoctorSpecialty specialty) =>
    registry.listDoctors().firstWhere((d) => d.specialty == specialty).id;

int _conscriptId(CommissariatRegistry registry, String lastName) =>
    registry.listConscripts().firstWhere((c) => c.lastName == lastName).id;
