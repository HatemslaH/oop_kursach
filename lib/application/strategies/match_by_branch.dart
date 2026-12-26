import 'package:oop_kursach/application/strategies/i_assignment_criterion.dart';
import 'package:oop_kursach/application/strategies/match_by_open_slots.dart' show selectByOpenSlots;
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';

class MatchByBranch implements IAssignmentCriterion {
  MatchByBranch({required this.branch});

  final ServiceBranch branch;

  /// Реестр заранее отбирает места в частях выбранного рода войск.
  @override
  ServicePost? select(Conscript conscript, List<ServicePost> posts) => selectByOpenSlots(posts);
}
