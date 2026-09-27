import 'package:oop_kursach/domain/entities/person.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';

class Doctor extends Person {
  Doctor({
    required super.id,
    required super.lastName,
    required super.firstName,
    required super.middleName,
    required super.birthDate,
    required this.specialty,
    required this.yearsOfPractice,
  });

  DoctorSpecialty specialty;
  int yearsOfPractice;
}
