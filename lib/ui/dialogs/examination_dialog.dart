import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

/// Диалог осмотра (Ф7).
class ExaminationDialog {
  ExaminationDialog({required this._registry, required this._conscriptId});

  final CommissariatRegistry _registry;
  final int _conscriptId;

  int? doctorId;
  DateTime examDate = DateTime.now();
  FitnessCategory? fitness;
  String conclusion = '';

  Future<void> open(BuildContext context) {
    doctorId ??= _registry.listDoctors().firstOrNull?.id;
    fitness ??= FitnessCategory.fit;
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => _ExaminationDialogWidget(dialog: this, dialogContext: dialogContext),
    );
  }

  Future<void> confirm(BuildContext context) async {
    if (doctorId == null || fitness == null || conclusion.trim().isEmpty) {
      await showOperationFeedback(context, OperationResult.fail('Заполните врача, категорию и заключение.'));
      return;
    }
    final result = _registry.registerExamination(
      conscriptId: _conscriptId,
      doctorId: doctorId!,
      examDate: examDate,
      partialFitness: fitness!,
      conclusion: conclusion,
    );
    await showOperationFeedback(context, result);
    if (result.success && context.mounted) {
      dismiss(context);
    }
  }

  void dismiss(BuildContext context) => Navigator.pop(context);
}

class _ExaminationDialogWidget extends StatefulWidget {
  const _ExaminationDialogWidget({required this.dialog, required this.dialogContext});

  final ExaminationDialog dialog;
  final BuildContext dialogContext;

  @override
  State<_ExaminationDialogWidget> createState() => _ExaminationDialogWidgetState();
}

class _ExaminationDialogWidgetState extends State<_ExaminationDialogWidget> {
  late final TextEditingController _conclusionCtrl;

  @override
  void initState() {
    super.initState();
    _conclusionCtrl = TextEditingController(text: widget.dialog.conclusion);
  }

  @override
  void dispose() {
    _conclusionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final person = widget.dialog._registry.listConscripts().firstWhere((p) => p.id == widget.dialog._conscriptId);
    final doctors = widget.dialog._registry.listDoctors();
    return AlertDialog(
      key: const ValueKey('examination_dialog'),
      title: const Text('Осмотр призывника'),
      content: spacedDialogBody(
        width: 480,
        children: [
          Text(person.fullName(), style: Theme.of(context).textTheme.titleMedium),
          if (doctors.isEmpty) const Text('Сначала добавьте врача в разделе «Врачи».'),
          DropdownButtonFormField<int>(
            key: const ValueKey('exam_doctor'),
            initialValue: widget.dialog.doctorId,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Врач'),
            items: doctors
                .map((d) => DropdownMenuItem(value: d.id, child: Text('${d.fullName()} (${d.specialty.label})')))
                .toList(),
            onChanged: (v) => setState(() => widget.dialog.doctorId = v),
          ),
          DropdownButtonFormField<FitnessCategory>(
            key: const ValueKey('exam_fitness'),
            initialValue: widget.dialog.fitness,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Частная категория'),
            items: FitnessCategory.values.map((f) => DropdownMenuItem(value: f, child: Text(f.displayLetter))).toList(),
            onChanged: (v) => setState(() => widget.dialog.fitness = v),
          ),
          TextField(
            key: const ValueKey('exam_conclusion'),
            controller: _conclusionCtrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Заключение', alignLabelWithHint: true),
            onChanged: (v) => widget.dialog.conclusion = v,
          ),
        ],
      ),
      actions: [
        TextButton(
          key: const ValueKey('exam_cancel'),
          onPressed: () => widget.dialog.dismiss(widget.dialogContext),
          child: const Text('Отмена'),
        ),
        FilledButton(
          key: const ValueKey('exam_confirm'),
          onPressed: doctors.isEmpty ? null : () => widget.dialog.confirm(widget.dialogContext),
          child: const Text('Сохранить'),
        ),
      ],
    );
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull {
    final it = iterator;
    if (it.moveNext()) {
      return it.current;
    }
    return null;
  }
}
