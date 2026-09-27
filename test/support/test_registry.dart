import 'package:oop_kursach/application/assignment_service.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/medical_board.dart';

CommissariatRegistry createTestRegistry({DataStore? store}) {
  final dataStore = store ?? DataStore();
  final board = MedicalBoard(store: dataStore);
  final assignment = AssignmentService(store: dataStore);
  return CommissariatRegistry(store: dataStore, medicalBoard: board, assignmentService: assignment);
}
