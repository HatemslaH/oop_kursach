import 'package:flutter_test/flutter_test.dart';
import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/medical_board.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

void main() {
  late DataStore store;
  late MedicalBoard board;

  setUp(() {
    store = DataStore();
    board = MedicalBoard(store: store);
    store.addDoctor(
      Doctor(
        id: 0,
        lastName: 'A',
        firstName: 'B',
        middleName: '',
        birthDate: DateTime(1970, 1, 1),
        specialty: DoctorSpecialty.therapist,
        yearsOfPractice: 5,
      ),
    );
    store.addConscript(
      Conscript(
        id: 0,
        lastName: 'Иванов',
        firstName: 'И',
        middleName: '',
        birthDate: DateTime(2004, 1, 1),
        address: '',
        education: '',
        specialtyCode: '',
      ),
    );
  });

  test('recalculate выбирает самую строгую категорию', () {
    final c = store.findConscript(1)!;
    board.registerExamination(
      conscriptId: 1,
      doctorId: 1,
      examDate: DateTime(2026, 1, 1),
      partialFitness: FitnessCategory.fit,
      conclusion: 'ok',
    );
    board.registerExamination(
      conscriptId: 1,
      doctorId: 1,
      examDate: DateTime(2026, 1, 2),
      partialFitness: FitnessCategory.minorLimits,
      conclusion: 'ok2',
    );
    expect(c.fitness, FitnessCategory.minorLimits);
    expect(c.status, ConscriptStatus.examined);
  });

  test('отказ осмотра при статусе Assigned', () {
    final c = store.findConscript(1)!;
    c.setStatus(ConscriptStatus.assigned);
    store.updateConscript(c);
    final result = board.registerExamination(
      conscriptId: 1,
      doctorId: 1,
      examDate: DateTime(2026, 1, 1),
      partialFitness: FitnessCategory.fit,
      conclusion: 'x',
    );
    expect(result.success, isFalse);
  });
}
