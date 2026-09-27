import 'package:oop_kursach/domain/entities/person.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

class Conscript extends Person {
  Conscript({
    required super.id,
    required super.lastName,
    required super.firstName,
    required super.middleName,
    required super.birthDate,
    required this.address,
    required this.education,
    required this.specialtyCode,
    this.fitness,
    ConscriptStatus? status,
  }) : status = status ?? ConscriptStatus.onRecord;

  String address;
  String education;
  String specialtyCode;
  FitnessCategory? fitness;
  ConscriptStatus status;

  void setFitness(FitnessCategory fitness) {
    this.fitness = fitness;
  }

  void setStatus(ConscriptStatus status) {
    this.status = status;
  }

  bool isEligibleForAssignment() => status == ConscriptStatus.examined &&
        (fitness == FitnessCategory.fit || fitness == FitnessCategory.minorLimits);
}
