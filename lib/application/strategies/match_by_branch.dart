import 'package:oop_kursach/application/strategies/i_assignment_criterion.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';

class MatchByBranch implements IAssignmentCriterion {
  MatchByBranch({required this._branch});

  final ServiceBranch _branch;

  @override
  ServicePost? select(Conscript conscript, List<ServicePost> posts) {
    // Фильтрация по роду войск выполняется в AssignmentService через eligiblePosts + unit lookup.
    if (posts.isEmpty) {
      return null;
    }
    final sorted = List<ServicePost>.from(posts);
    sorted.sort((a, b) {
      final slots = b.openSlots().compareTo(a.openSlots());
      if (slots != 0) {
        return slots;
      }
      return a.id.compareTo(b.id);
    });
    return sorted.first;
  }

  ServiceBranch get branch => _branch;
}
