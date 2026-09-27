import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';

class Assignment {
  Assignment({
    required this.id,
    required this.conscript,
    required this.post,
    required this.employee,
    required this.assignedOn,
    required this.orderNumber,
  });

  int id;
  Conscript conscript;
  ServicePost post;
  Employee employee;
  DateTime assignedOn;
  String orderNumber;
}
