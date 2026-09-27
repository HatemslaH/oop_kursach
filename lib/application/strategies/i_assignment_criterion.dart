import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

abstract class IAssignmentCriterion {
  ServicePost? select(Conscript conscript, List<ServicePost> posts);
}
