import 'package:oop_kursach/application/data_store.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

class MedicalBoard {
  MedicalBoard({required this._store});

  final DataStore _store;

  OperationResult registerExamination({
    required int conscriptId,
    required int doctorId,
    required DateTime examDate,
    required FitnessCategory partialFitness,
    required String conclusion,
  }) {
    final conscript = _store.findConscript(conscriptId);
    final doctor = _store.findDoctor(doctorId);
    if (conscript == null) {
      return OperationResult.fail('Призывник не найден.');
    }
    if (doctor == null) {
      return OperationResult.fail('Врач не найден.');
    }
    if (conclusion.trim().isEmpty) {
      return OperationResult.fail('Текст заключения осмотра обязателен.');
    }
    if (conscript.status == ConscriptStatus.assigned) {
      return OperationResult.fail(
        'Нельзя менять осмотры у распределённого призывника. Сначала отмените распределение.',
      );
    }

    final existing = _store.findExamination(conscriptId, doctorId);
    if (existing != null) {
      existing.examDate = examDate;
      existing.partialFitness = partialFitness;
      existing.conclusion = conclusion;
      _store.updateExamination(existing);
    } else {
      _store.addExamination(
        Examination(
          id: 0,
          conscript: conscript,
          doctor: doctor,
          examDate: examDate,
          partialFitness: partialFitness,
          conclusion: conclusion,
        ),
      );
    }

    recalculate(conscript);
    return OperationResult.ok('Осмотр зарегистрирован.');
  }

  void recalculate(Conscript conscript) {
    final exams = _store.examinationsOf(conscript.id);
    if (exams.isEmpty) {
      conscript.fitness = null;
      conscript.setStatus(ConscriptStatus.onRecord);
    } else {
      final strictest = FitnessCategoryStrictness.strictestOf(exams.map((e) => e.partialFitness));
      conscript.setFitness(strictest);
      conscript.setStatus(ConscriptStatus.examined);
    }
    _store.updateConscript(conscript);
  }
}
