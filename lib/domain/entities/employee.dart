import 'package:oop_kursach/domain/entities/person.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';

class Employee extends Person {
  Employee({
    required super.id,
    required super.lastName,
    required super.firstName,
    required super.middleName,
    required super.birthDate,
    required this.role,
    required this.phone,
  });

  StaffRole role;
  String phone;
}
