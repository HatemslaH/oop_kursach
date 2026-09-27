import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/application/strategies/i_assignment_criterion.dart';
import 'package:oop_kursach/domain/entities/assignment.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';

class AssignmentService {
  AssignmentService({required this._store});

  final DataStore _store;
  IAssignmentCriterion? _criterion;

  void setCriterion(IAssignmentCriterion criterion) {
    _criterion = criterion;
  }

  List<ServicePost> eligiblePosts(Conscript conscript) {
    final fitness = conscript.fitness;
    if (fitness == null) {
      return [];
    }
    return _store.listPosts().where((p) => p.openSlots() > 0 && p.accepts(fitness)).toList();
  }

  OperationResult assign({
    required int conscriptId,
    required int employeeId,
    required String orderNumber,
    required DateTime assignedOn,
    List<ServicePost>? branchFilteredPosts,
  }) {
    final conscript = _store.findConscript(conscriptId);
    if (conscript == null) {
      return OperationResult.fail('Призывник не найден.');
    }
    if (!conscript.isEligibleForAssignment()) {
      return OperationResult.fail('Призывник не допускается к распределению.');
    }
    final employee = _store.findEmployee(employeeId);
    if (employee == null) {
      return OperationResult.fail('Сотрудник не найден.');
    }
    if (orderNumber.trim().isEmpty) {
      return OperationResult.fail('Номер приказа обязателен.');
    }
    if (_store.assignmentOf(conscriptId) != null) {
      return OperationResult.fail('У призывника уже есть действующее распределение.');
    }
    final criterion = _criterion;
    if (criterion == null) {
      return OperationResult.fail('Критерий подбора не задан.');
    }

    var posts = eligiblePosts(conscript);
    if (branchFilteredPosts != null) {
      posts = branchFilteredPosts;
    }
    if (posts.isEmpty) {
      return OperationResult.fail('Нет подходящих свободных мест.');
    }

    final selected = criterion.select(conscript, posts);
    if (selected == null) {
      return OperationResult.fail('Не удалось подобрать место по выбранному критерию.');
    }
    if (selected.openSlots() <= 0) {
      return OperationResult.fail('На выбранном месте нет свободных слотов.');
    }

    _store.addAssignment(
      Assignment(
        id: 0,
        conscript: conscript,
        post: selected,
        employee: employee,
        assignedOn: assignedOn,
        orderNumber: orderNumber.trim(),
      ),
    );
    conscript.setStatus(ConscriptStatus.assigned);
    _store.updateConscript(conscript);
    return OperationResult.ok('Призывник распределён на место «${selected.postTitle}».');
  }

  OperationResult cancel(int conscriptId) {
    final assignment = _store.assignmentOf(conscriptId);
    if (assignment == null) {
      return OperationResult.fail('Распределение не найдено.');
    }
    _store.removeAssignment(assignment.id);
    final conscript = _store.findConscript(conscriptId);
    if (conscript != null) {
      conscript.setStatus(ConscriptStatus.examined);
      _store.updateConscript(conscript);
    }
    return OperationResult.ok('Распределение отменено.');
  }
}
