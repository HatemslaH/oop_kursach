import 'package:oop_kursach/domain/entities/assignment.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/entities/military_commissariat.dart';
import 'package:oop_kursach/domain/entities/military_unit.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

/// Хранит объекты в памяти. За чтение и запись в SQLite отвечает StorePersistence.
class DataStore {
  DataStore({MilitaryCommissariat? initialCommissariat})
    : _commissariat = initialCommissariat ?? MilitaryCommissariat(name: 'Военный комиссариат', address: '', phone: '');

  MilitaryCommissariat _commissariat;
  final List<Employee> _employees = [];
  final List<Doctor> _doctors = [];
  final List<Conscript> _conscripts = [];
  final List<MilitaryUnit> _units = [];
  final List<ServicePost> _posts = [];
  final List<Examination> _examinations = [];
  final List<Assignment> _assignments = [];

  int _nextEmployeeId = 1;
  int _nextDoctorId = 1;
  int _nextConscriptId = 1;
  int _nextUnitId = 1;
  int _nextPostId = 1;
  int _nextExaminationId = 1;
  int _nextAssignmentId = 1;

  void resetIdsForEmptyStore() {
    _nextEmployeeId = 1;
    _nextDoctorId = 1;
    _nextConscriptId = 1;
    _nextUnitId = 1;
    _nextPostId = 1;
    _nextExaminationId = 1;
    _nextAssignmentId = 1;
  }

  int get nextEmployeeId => _nextEmployeeId;
  int get nextDoctorId => _nextDoctorId;
  int get nextConscriptId => _nextConscriptId;
  int get nextUnitId => _nextUnitId;
  int get nextPostId => _nextPostId;
  int get nextExaminationId => _nextExaminationId;
  int get nextAssignmentId => _nextAssignmentId;

  MilitaryCommissariat getMilitaryCommissariat() => _commissariat;

  void saveMilitaryCommissariat(MilitaryCommissariat commissariat) {
    _commissariat = commissariat;
  }

  int addEmployee(Employee employee) {
    employee.id = _nextEmployeeId++;
    _employees.add(employee);
    return employee.id;
  }

  List<Employee> listEmployees() => List.unmodifiable(_employees);

  Employee? findEmployee(int id) => _employees.where((employee) => employee.id == id).firstOrNull;

  void updateEmployee(Employee employee) {
    final index = _employees.indexWhere((item) => item.id == employee.id);
    if (index >= 0) {
      _employees[index] = employee;
    }
  }

  void removeEmployee(int id) {
    _employees.removeWhere((employee) => employee.id == id);
  }

  int addDoctor(Doctor doctor) {
    doctor.id = _nextDoctorId++;
    _doctors.add(doctor);
    return doctor.id;
  }

  List<Doctor> listDoctors() => List.unmodifiable(_doctors);

  Doctor? findDoctor(int id) => _doctors.where((doctor) => doctor.id == id).firstOrNull;

  void updateDoctor(Doctor doctor) {
    final index = _doctors.indexWhere((item) => item.id == doctor.id);
    if (index >= 0) {
      _doctors[index] = doctor;
    }
  }

  void removeDoctor(int id) {
    _doctors.removeWhere((doctor) => doctor.id == id);
  }

  int addConscript(Conscript conscript) {
    conscript.id = _nextConscriptId++;
    _conscripts.add(conscript);
    return conscript.id;
  }

  List<Conscript> listConscripts() => List.unmodifiable(_conscripts);

  Conscript? findConscript(int id) => _conscripts.where((conscript) => conscript.id == id).firstOrNull;

  void updateConscript(Conscript conscript) {
    final index = _conscripts.indexWhere((item) => item.id == conscript.id);
    if (index >= 0) {
      _conscripts[index] = conscript;
    }
  }

  void removeConscript(int id) {
    _conscripts.removeWhere((conscript) => conscript.id == id);
  }

  int addUnit(MilitaryUnit unit) {
    unit.id = _nextUnitId++;
    _units.add(unit);
    return unit.id;
  }

  List<MilitaryUnit> listUnits() => List.unmodifiable(_units);

  MilitaryUnit? findUnit(int id) => _units.where((unit) => unit.id == id).firstOrNull;

  void updateUnit(MilitaryUnit unit) {
    final index = _units.indexWhere((item) => item.id == unit.id);
    if (index >= 0) {
      _units[index] = unit;
    }
  }

  void removeUnit(int id) {
    _units.removeWhere((unit) => unit.id == id);
  }

  int addPost(ServicePost post) {
    post.id = _nextPostId++;
    _posts.add(post);
    _refreshPostAssignedCounts();
    return post.id;
  }

  List<ServicePost> listPosts() => List.unmodifiable(_posts);

  ServicePost? findPost(int id) => _posts.where((post) => post.id == id).firstOrNull;

  void updatePost(ServicePost post) {
    final index = _posts.indexWhere((item) => item.id == post.id);
    if (index >= 0) {
      _posts[index] = post;
    }
    _refreshPostAssignedCounts();
  }

  void removePost(int id) {
    _posts.removeWhere((post) => post.id == id);
    _refreshPostAssignedCounts();
  }

  List<ServicePost> postsOf(int unitId) => _posts.where((post) => post.unitId == unitId).toList();

  int addExamination(Examination examination) {
    examination.id = _nextExaminationId++;
    _examinations.add(examination);
    return examination.id;
  }

  List<Examination> listExaminations() => List.unmodifiable(_examinations);

  Examination? findExamination(int conscriptId, int doctorId) => _examinations
      .where((examination) => examination.conscript.id == conscriptId && examination.doctor.id == doctorId)
      .firstOrNull;

  Examination? findExaminationById(int id) => _examinations.where((examination) => examination.id == id).firstOrNull;

  void updateExamination(Examination examination) {
    final index = _examinations.indexWhere((item) => item.id == examination.id);
    if (index >= 0) {
      _examinations[index] = examination;
    }
  }

  void removeExamination(int id) {
    _examinations.removeWhere((examination) => examination.id == id);
  }

  List<Examination> examinationsOf(int conscriptId) =>
      _examinations.where((examination) => examination.conscript.id == conscriptId).toList();

  int addAssignment(Assignment assignment) {
    assignment.id = _nextAssignmentId++;
    _assignments.add(assignment);
    _refreshPostAssignedCounts();
    return assignment.id;
  }

  List<Assignment> listAssignments() => List.unmodifiable(_assignments);

  Assignment? findAssignment(int id) => _assignments.where((assignment) => assignment.id == id).firstOrNull;

  void removeAssignment(int id) {
    _assignments.removeWhere((assignment) => assignment.id == id);
    _refreshPostAssignedCounts();
  }

  Assignment? assignmentOf(int conscriptId) =>
      _assignments.where((assignment) => assignment.conscript.id == conscriptId).firstOrNull;

  List<Assignment> assignmentsAt(int postId) =>
      _assignments.where((assignment) => assignment.post.id == postId).toList();

  void _refreshPostAssignedCounts() {
    for (final post in _posts) {
      post.assignedCount = assignmentsAt(post.id).length;
    }
  }

  /// Восстанавливает объекты и счётчики идентификаторов из базы данных.
  void replaceAll({
    required MilitaryCommissariat commissariat,
    required List<Employee> employees,
    required List<Doctor> doctors,
    required List<Conscript> conscripts,
    required List<MilitaryUnit> units,
    required List<ServicePost> posts,
    required List<Examination> examinations,
    required List<Assignment> assignments,
    required int nextEmployeeId,
    required int nextDoctorId,
    required int nextConscriptId,
    required int nextUnitId,
    required int nextPostId,
    required int nextExaminationId,
    required int nextAssignmentId,
  }) {
    _commissariat = commissariat;
    _employees
      ..clear()
      ..addAll(employees);
    _doctors
      ..clear()
      ..addAll(doctors);
    _conscripts
      ..clear()
      ..addAll(conscripts);
    _units
      ..clear()
      ..addAll(units);
    _posts
      ..clear()
      ..addAll(posts);
    _examinations
      ..clear()
      ..addAll(examinations);
    _assignments
      ..clear()
      ..addAll(assignments);
    _nextEmployeeId = nextEmployeeId;
    _nextDoctorId = nextDoctorId;
    _nextConscriptId = nextConscriptId;
    _nextUnitId = nextUnitId;
    _nextPostId = nextPostId;
    _nextExaminationId = nextExaminationId;
    _nextAssignmentId = nextAssignmentId;
    _refreshPostAssignedCounts();
  }

  void clearAll() {
    _commissariat = MilitaryCommissariat(name: 'Военный комиссариат', address: '', phone: '');
    _employees.clear();
    _doctors.clear();
    _conscripts.clear();
    _units.clear();
    _posts.clear();
    _examinations.clear();
    _assignments.clear();
    resetIdsForEmptyStore();
  }
}
