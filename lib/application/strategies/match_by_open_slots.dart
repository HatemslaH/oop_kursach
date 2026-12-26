import 'package:oop_kursach/application/strategies/i_assignment_criterion.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

class MatchByOpenSlots implements IAssignmentCriterion {
  @override
  ServicePost? select(Conscript conscript, List<ServicePost> posts) => selectByOpenSlots(posts);
}

/// При равном числе свободных мест выбираем должность с меньшим ID.
ServicePost? selectByOpenSlots(List<ServicePost> posts) {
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
