import 'package:oop_kursach/application/assignment_service.dart';
import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/application/medical_board.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/application/person_validation.dart';
import 'package:oop_kursach/application/strategies/match_by_branch.dart';
import 'package:oop_kursach/application/strategies/match_by_open_slots.dart';
import 'package:oop_kursach/application/strategies/match_by_specialty.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/entities/military_commissariat.dart';
import 'package:oop_kursach/domain/entities/military_unit.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/criterion.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';

class CommissariatRegistry {
  CommissariatRegistry({required this._store, required this._medicalBoard, required this._assignmentService});

  final DataStore _store;
  final MedicalBoard _medicalBoard;
  final AssignmentService _assignmentService;
  final List<IObserver> _observers = [];

  /// Вызывается после успешного изменения данных (для сохранения в БД).
  void Function()? onDataChanged;

  DataStore get store => _store;

  void subscribe(IObserver observer) {
    if (!_observers.contains(observer)) {
      _observers.add(observer);
    }
  }

  void unsubscribe(IObserver observer) {
    _observers.remove(observer);
  }

  void notify() {
    // Наблюдатель может отписаться во время обновления.
    for (final observer in _observers.toList()) {
      observer.refresh();
    }
    onDataChanged?.call();
  }

  OperationResult _changed(String message) {
    notify();
    return OperationResult.ok(message);
  }

  OperationResult _notifyOnSuccess(OperationResult result) {
    if (result.success) {
      notify();
    }
    return result;
  }

  MilitaryCommissariat getCard() => _store.getMilitaryCommissariat();

  OperationResult updateCard({required String name, required String address, required String phone}) {
    _store.saveMilitaryCommissariat(MilitaryCommissariat(name: name, address: address, phone: phone));
    return _changed('Карточка военкомата сохранена.');
  }

  OperationResult addEmployee({
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required StaffRole role,
    required String phone,
  }) {
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    _store.addEmployee(
      Employee(
        id: 0,
        lastName: lastName.trim(),
        firstName: firstName.trim(),
        middleName: middleName.trim(),
        birthDate: birthDate,
        role: role,
        phone: phone.trim(),
      ),
    );
    return _changed('Сотрудник добавлен.');
  }

  OperationResult updateEmployee({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required StaffRole role,
    required String phone,
  }) {
    final existing = _store.findEmployee(id);
    if (existing == null) {
      return OperationResult.fail('Сотрудник не найден.');
    }
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    existing
      ..lastName = lastName.trim()
      ..firstName = firstName.trim()
      ..middleName = middleName.trim()
      ..birthDate = birthDate
      ..role = role
      ..phone = phone.trim();
    _store.updateEmployee(existing);
    return _changed('Сотрудник обновлён.');
  }

  OperationResult removeEmployee(int id) {
    final hasAssignments = _store.listAssignments().any((assignment) => assignment.employee.id == id);
    if (hasAssignments) {
      return OperationResult.fail('Нельзя удалить сотрудника: он указан в распределении.');
    }
    if (_store.findEmployee(id) == null) {
      return OperationResult.fail('Сотрудник не найден.');
    }
    _store.removeEmployee(id);
    return _changed('Сотрудник удалён.');
  }

  List<Employee> listEmployees() => _store.listEmployees();

  OperationResult addDoctor({
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required DoctorSpecialty specialty,
    required int yearsOfPractice,
  }) {
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    if (yearsOfPractice < 0) {
      return OperationResult.fail('Стаж не может быть отрицательным.');
    }
    _store.addDoctor(
      Doctor(
        id: 0,
        lastName: lastName.trim(),
        firstName: firstName.trim(),
        middleName: middleName.trim(),
        birthDate: birthDate,
        specialty: specialty,
        yearsOfPractice: yearsOfPractice,
      ),
    );
    return _changed('Врач добавлен.');
  }

  OperationResult updateDoctor({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required DoctorSpecialty specialty,
    required int yearsOfPractice,
  }) {
    final existing = _store.findDoctor(id);
    if (existing == null) {
      return OperationResult.fail('Врач не найден.');
    }
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    if (yearsOfPractice < 0) {
      return OperationResult.fail('Стаж не может быть отрицательным.');
    }
    existing
      ..lastName = lastName.trim()
      ..firstName = firstName.trim()
      ..middleName = middleName.trim()
      ..birthDate = birthDate
      ..specialty = specialty
      ..yearsOfPractice = yearsOfPractice;
    _store.updateDoctor(existing);
    return _changed('Врач обновлён.');
  }

  OperationResult removeDoctor(int id) {
    final hasExams = _store.listExaminations().any((e) => e.doctor.id == id);
    if (hasExams) {
      return OperationResult.fail('Нельзя удалить врача: есть его осмотры.');
    }
    if (_store.findDoctor(id) == null) {
      return OperationResult.fail('Врач не найден.');
    }
    _store.removeDoctor(id);
    return _changed('Врач удалён.');
  }

  List<Doctor> listDoctors() => _store.listDoctors();

  OperationResult addConscript({
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required String address,
    required String education,
    required String specialtyCode,
  }) {
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    _store.addConscript(
      Conscript(
        id: 0,
        lastName: lastName.trim(),
        firstName: firstName.trim(),
        middleName: middleName.trim(),
        birthDate: birthDate,
        address: address.trim(),
        education: education.trim(),
        specialtyCode: specialtyCode.trim(),
      ),
    );
    return _changed('Призывник добавлен.');
  }

  OperationResult updateConscript({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required String address,
    required String education,
    required String specialtyCode,
  }) {
    final existing = _store.findConscript(id);
    if (existing == null) {
      return OperationResult.fail('Призывник не найден.');
    }
    final validationError = validatePersonNames(lastName: lastName, firstName: firstName, birthDate: birthDate);
    if (validationError != null) {
      return OperationResult.fail(validationError);
    }
    existing
      ..lastName = lastName.trim()
      ..firstName = firstName.trim()
      ..middleName = middleName.trim()
      ..birthDate = birthDate
      ..address = address.trim()
      ..education = education.trim()
      ..specialtyCode = specialtyCode.trim();
    _store.updateConscript(existing);
    return _changed('Призывник обновлён.');
  }

  OperationResult removeConscript(int id) {
    if (_store.examinationsOf(id).isNotEmpty) {
      return OperationResult.fail('Нельзя удалить призывника: есть осмотры.');
    }
    if (_store.assignmentOf(id) != null) {
      return OperationResult.fail('Нельзя удалить призывника: есть распределение.');
    }
    if (_store.findConscript(id) == null) {
      return OperationResult.fail('Призывник не найден.');
    }
    _store.removeConscript(id);
    return _changed('Призывник удалён.');
  }

  List<Conscript> listConscripts() => _store.listConscripts();

  OperationResult addUnit({
    required String number,
    required String name,
    required ServiceBranch branch,
    required String locality,
  }) {
    if (number.trim().isEmpty || name.trim().isEmpty) {
      return OperationResult.fail('Номер и название части обязательны.');
    }
    _store.addUnit(
      MilitaryUnit(id: 0, number: number.trim(), name: name.trim(), branch: branch, locality: locality.trim()),
    );
    return _changed('Воинская часть добавлена.');
  }

  OperationResult updateUnit({
    required int id,
    required String number,
    required String name,
    required ServiceBranch branch,
    required String locality,
  }) {
    final existing = _store.findUnit(id);
    if (existing == null) {
      return OperationResult.fail('Часть не найдена.');
    }
    if (number.trim().isEmpty || name.trim().isEmpty) {
      return OperationResult.fail('Номер и название части обязательны.');
    }
    existing
      ..number = number.trim()
      ..name = name.trim()
      ..branch = branch
      ..locality = locality.trim();
    _store.updateUnit(existing);
    return _changed('Часть обновлена.');
  }

  OperationResult removeUnit(int id) {
    if (_store.postsOf(id).isNotEmpty) {
      return OperationResult.fail('Нельзя удалить часть: у неё есть места службы.');
    }
    if (_store.findUnit(id) == null) {
      return OperationResult.fail('Часть не найдена.');
    }
    _store.removeUnit(id);
    return _changed('Часть удалена.');
  }

  List<MilitaryUnit> listUnits() => _store.listUnits();

  OperationResult addPost({
    required int unitId,
    required String postTitle,
    required String specialtyCode,
    required bool acceptsMinorLimits,
    required int slotCount,
  }) {
    if (_store.findUnit(unitId) == null) {
      return OperationResult.fail('Часть не найдена.');
    }
    if (postTitle.trim().isEmpty) {
      return OperationResult.fail('Название должности обязательно.');
    }
    if (slotCount < 1) {
      return OperationResult.fail('Число мест должно быть не меньше 1.');
    }
    _store.addPost(
      ServicePost(
        id: 0,
        unitId: unitId,
        postTitle: postTitle.trim(),
        specialtyCode: specialtyCode.trim(),
        acceptsMinorLimits: acceptsMinorLimits,
        slotCount: slotCount,
      ),
    );
    return _changed('Место службы добавлено.');
  }

  OperationResult updatePost({
    required int id,
    required String postTitle,
    required String specialtyCode,
    required bool acceptsMinorLimits,
    required int slotCount,
  }) {
    final existing = _store.findPost(id);
    if (existing == null) {
      return OperationResult.fail('Место не найдено.');
    }
    if (postTitle.trim().isEmpty) {
      return OperationResult.fail('Название должности обязательно.');
    }
    final occupied = _store.assignmentsAt(id).length;
    if (slotCount < 1) {
      return OperationResult.fail('Число мест должно быть не меньше 1.');
    }
    if (slotCount < occupied) {
      return OperationResult.fail('Число мест нельзя сделать меньше уже занятых ($occupied).');
    }
    existing
      ..postTitle = postTitle.trim()
      ..specialtyCode = specialtyCode.trim()
      ..acceptsMinorLimits = acceptsMinorLimits
      ..slotCount = slotCount;
    _store.updatePost(existing);
    return _changed('Место обновлено.');
  }

  OperationResult removePost(int id) {
    if (_store.assignmentsAt(id).isNotEmpty) {
      return OperationResult.fail('Нельзя удалить место: на него есть распределения.');
    }
    if (_store.findPost(id) == null) {
      return OperationResult.fail('Место не найдено.');
    }
    _store.removePost(id);
    return _changed('Место удалено.');
  }

  List<ServicePost> postsOf(int unitId) => _store.postsOf(unitId);

  OperationResult registerExamination({
    required int conscriptId,
    required int doctorId,
    required DateTime examDate,
    required FitnessCategory partialFitness,
    required String conclusion,
  }) {
    final result = _medicalBoard.registerExamination(
      conscriptId: conscriptId,
      doctorId: doctorId,
      examDate: examDate,
      partialFitness: partialFitness,
      conclusion: conclusion,
    );
    return _notifyOnSuccess(result);
  }

  List<Examination> examinationsOf(int conscriptId) => _store.examinationsOf(conscriptId);

  OperationResult assign({
    required int conscriptId,
    required int employeeId,
    required String orderNumber,
    required Criterion criterion,
    ServiceBranch? branch,
    DateTime? assignedOn,
  }) {
    if (criterion == Criterion.byBranch && branch == null) {
      return OperationResult.fail('Для критерия по роду войск укажите род войск.');
    }

    _assignmentService.setCriterion(switch (criterion) {
      Criterion.bySpecialty => MatchBySpecialty(),
      Criterion.byOpenSlots => MatchByOpenSlots(),
      Criterion.byBranch => MatchByBranch(branch: branch!),
    });

    List<ServicePost>? branchPosts;
    if (criterion == Criterion.byBranch) {
      final conscript = _store.findConscript(conscriptId);
      if (conscript == null) {
        return OperationResult.fail('Призывник не найден.');
      }
      branchPosts = _assignmentService.eligiblePosts(conscript).where((post) {
        final unit = _store.findUnit(post.unitId);
        return unit != null && unit.branch == branch;
      }).toList();
    }

    final result = _assignmentService.assign(
      conscriptId: conscriptId,
      employeeId: employeeId,
      orderNumber: orderNumber,
      assignedOn: assignedOn ?? DateTime.now(),
      branchFilteredPosts: branchPosts,
    );
    return _notifyOnSuccess(result);
  }

  OperationResult cancelAssignment(int conscriptId) {
    final result = _assignmentService.cancel(conscriptId);
    return _notifyOnSuccess(result);
  }

  List<Conscript> unassignedFitConscripts() => _store
      .listConscripts()
      .where((conscript) => conscript.isEligibleForAssignment() && _store.assignmentOf(conscript.id) == null)
      .toList();

  List<ServicePost> allPosts() => _store.listPosts();
}
