import 'package:oop_kursach/domain/entities/assignment.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/entities/military_commissariat.dart';
import 'package:oop_kursach/domain/entities/military_unit.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

/// Хранилище объектов на время работы программы (в памяти; персистентная обёртка — в data/).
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

  Employee? findEmployee(int id) {
    for (final e in _employees) {
      if (e.id == id) {
        return e;
      }
    }
    return null;
  }

  void updateEmployee(Employee employee) {
    final index = _employees.indexWhere((e) => e.id == employee.id);
    if (index >= 0) {
      _employees[index] = employee;
    }
  }

  void removeEmployee(int id) {
    _employees.removeWhere((e) => e.id == id);
  }

  int addDoctor(Doctor doctor) {
    doctor.id = _nextDoctorId++;
    _doctors.add(doctor);
    return doctor.id;
  }

  List<Doctor> listDoctors() => List.unmodifiable(_doctors);

  Doctor? findDoctor(int id) {
    for (final d in _doctors) {
      if (d.id == id) {
        return d;
      }
    }
    return null;
  }

  void updateDoctor(Doctor doctor) {
    final index = _doctors.indexWhere((d) => d.id == doctor.id);
    if (index >= 0) {
      _doctors[index] = doctor;
    }
  }

  void removeDoctor(int id) {
    _doctors.removeWhere((d) => d.id == id);
  }

  int addConscript(Conscript conscript) {
    conscript.id = _nextConscriptId++;
    _conscripts.add(conscript);
    return conscript.id;
  }

  List<Conscript> listConscripts() => List.unmodifiable(_conscripts);

  Conscript? findConscript(int id) {
    for (final c in _conscripts) {
      if (c.id == id) {
        return c;
      }
    }
    return null;
  }

  void updateConscript(Conscript conscript) {
    final index = _conscripts.indexWhere((c) => c.id == conscript.id);
    if (index >= 0) {
      _conscripts[index] = conscript;
    }
  }

  void removeConscript(int id) {
    _conscripts.removeWhere((c) => c.id == id);
  }

  int addUnit(MilitaryUnit unit) {
    unit.id = _nextUnitId++;
    _units.add(unit);
    return unit.id;
  }

  List<MilitaryUnit> listUnits() => List.unmodifiable(_units);

  MilitaryUnit? findUnit(int id) {
    for (final u in _units) {
      if (u.id == id) {
        return u;
      }
    }
    return null;
  }

  void updateUnit(MilitaryUnit unit) {
    final index = _units.indexWhere((u) => u.id == unit.id);
    if (index >= 0) {
      _units[index] = unit;
    }
  }

  void removeUnit(int id) {
    _units.removeWhere((u) => u.id == id);
  }

  int addPost(ServicePost post) {
    post.id = _nextPostId++;
    _posts.add(post);
    _refreshPostAssignedCounts();
    return post.id;
  }

  List<ServicePost> listPosts() => List.unmodifiable(_posts);

  ServicePost? findPost(int id) {
    for (final p in _posts) {
      if (p.id == id) {
        return p;
      }
    }
    return null;
  }

  void updatePost(ServicePost post) {
    final index = _posts.indexWhere((p) => p.id == post.id);
    if (index >= 0) {
      _posts[index] = post;
    }
    _refreshPostAssignedCounts();
  }

  void removePost(int id) {
    _posts.removeWhere((p) => p.id == id);
    _refreshPostAssignedCounts();
  }

  List<ServicePost> postsOf(int unitId) => _posts.where((p) => p.unitId == unitId).toList();

  int addExamination(Examination examination) {
    examination.id = _nextExaminationId++;
    _examinations.add(examination);
    return examination.id;
  }

  List<Examination> listExaminations() => List.unmodifiable(_examinations);

  Examination? findExamination(int conscriptId, int doctorId) {
    for (final e in _examinations) {
      if (e.conscript.id == conscriptId && e.doctor.id == doctorId) {
        return e;
      }
    }
    return null;
  }

  Examination? findExaminationById(int id) {
    for (final e in _examinations) {
      if (e.id == id) {
        return e;
      }
    }
    return null;
  }

  void updateExamination(Examination examination) {
    final index = _examinations.indexWhere((e) => e.id == examination.id);
    if (index >= 0) {
      _examinations[index] = examination;
    }
  }

  void removeExamination(int id) {
    _examinations.removeWhere((e) => e.id == id);
  }

  List<Examination> examinationsOf(int conscriptId) =>
      _examinations.where((e) => e.conscript.id == conscriptId).toList();

  int addAssignment(Assignment assignment) {
    assignment.id = _nextAssignmentId++;
    _assignments.add(assignment);
    _refreshPostAssignedCounts();
    return assignment.id;
  }

  List<Assignment> listAssignments() => List.unmodifiable(_assignments);

  Assignment? findAssignment(int id) {
    for (final a in _assignments) {
      if (a.id == id) {
        return a;
      }
    }
    return null;
  }

  void removeAssignment(int id) {
    _assignments.removeWhere((a) => a.id == id);
    _refreshPostAssignedCounts();
  }

  Assignment? assignmentOf(int conscriptId) {
    for (final a in _assignments) {
      if (a.conscript.id == conscriptId) {
        return a;
      }
    }
    return null;
  }

  List<Assignment> assignmentsAt(int postId) => _assignments.where((a) => a.post.id == postId).toList();

  void _refreshPostAssignedCounts() {
    for (final post in _posts) {
      post.assignedCount = assignmentsAt(post.id).length;
    }
  }

  /// Загрузка состояния из персистентного слоя.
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
