import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';

class MilitaryUnit {
  MilitaryUnit({
    required this.id,
    required this.number,
    required this.name,
    required this.branch,
    required this.locality,
  });

  int id;
  String number;
  String name;
  ServiceBranch branch;
  String locality;

  int totalSlots(List<ServicePost> posts) => posts.where((p) => p.unitId == id).fold(0, (sum, p) => sum + p.slotCount);

  int openSlotCount(List<ServicePost> posts) =>
      posts.where((p) => p.unitId == id).fold(0, (sum, p) => sum + p.openSlots());
}
