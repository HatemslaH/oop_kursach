import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

class Examination {
  Examination({
    required this.id,
    required this.conscript,
    required this.doctor,
    required this.examDate,
    required this.partialFitness,
    required this.conclusion,
  });

  int id;
  Conscript conscript;
  Doctor doctor;
  DateTime examDate;
  FitnessCategory partialFitness;
  String conclusion;
}
