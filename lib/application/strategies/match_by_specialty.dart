import 'package:oop_kursach/application/strategies/i_assignment_criterion.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

class MatchBySpecialty implements IAssignmentCriterion {
  @override
  ServicePost? select(Conscript conscript, List<ServicePost> posts) {
    final code = conscript.specialtyCode.trim();
    if (code.isEmpty) {
      return null;
    }
    final matches = posts.where((p) => p.specialtyCode == code).toList();
    if (matches.isEmpty) {
      return null;
    }
    matches.sort((a, b) => b.openSlots().compareTo(a.openSlots()));
    return matches.first;
  }
}
