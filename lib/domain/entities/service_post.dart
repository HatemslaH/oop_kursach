import 'package:oop_kursach/domain/enums/fitness_category.dart';

class ServicePost {
  ServicePost({
    required this.id,
    required this.unitId,
    required this.postTitle,
    required this.specialtyCode,
    required this.acceptsMinorLimits,
    required this.slotCount,
    this.assignedCount = 0,
  });

  int id;
  int unitId;
  String postTitle;
  String specialtyCode;
  bool acceptsMinorLimits;
  int slotCount;

  /// Число распределений на место; задаётся хранилищем при загрузке.
  int assignedCount;

  int openSlots() => slotCount - assignedCount;

  bool accepts(FitnessCategory fitness) {
    switch (fitness) {
      case FitnessCategory.fit:
        return true;
      case FitnessCategory.minorLimits:
        return acceptsMinorLimits;
      case FitnessCategory.limited:
      case FitnessCategory.temporary:
      case FitnessCategory.unfit:
        return false;
    }
  }
}
