import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/ui/dialogs/assignment_dialog.dart';
import 'package:oop_kursach/ui/dialogs/examination_dialog.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class ConscriptPanel extends StatefulWidget {
  const ConscriptPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<ConscriptPanel> createState() => ConscriptPanelState();
}

class ConscriptPanelState extends State<ConscriptPanel> implements IObserver {
  int? selectedId;

  @override
  void initState() {
    super.initState();
    widget.registry.subscribe(this);
  }

  @override
  void dispose() {
    widget.registry.unsubscribe(this);
    super.dispose();
  }

  void show() => refresh();

  @override
  void refresh() => setState(() {});

  void close() => widget.registry.unsubscribe(this);

  List<Conscript> _items() => widget.registry.listConscripts();

  Future<void> add() async {
    final person = await showPersonFieldsDialog(context: context, title: 'Новый призывник');
    if (person == null || !mounted) {
      return;
    }
    final extra = await _pickExtra();
    if (extra == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.addConscript(
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        address: extra.address,
        education: extra.education,
        specialtyCode: extra.specialtyCode,
      ),
    );
    refresh();
  }

  Future<void> edit() async {
    final c = _items().where((x) => x.id == selectedId).firstOrNull;
    if (c == null) {
      return;
    }
    final person = await showPersonFieldsDialog(
      context: context,
      title: 'Редактировать призывника',
      lastName: c.lastName,
      firstName: c.firstName,
      middleName: c.middleName,
      birthDate: c.birthDate,
    );
    if (person == null || !mounted) {
      return;
    }
    final extra = await _pickExtra(address: c.address, education: c.education, specialtyCode: c.specialtyCode);
    if (extra == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.updateConscript(
        id: c.id,
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        address: extra.address,
        education: extra.education,
        specialtyCode: extra.specialtyCode,
      ),
    );
    refresh();
  }

  Future<void> remove() async {
    if (selectedId == null) {
      return;
    }
    await showOperationResultDialog(context, widget.registry.removeConscript(selectedId!));
    setState(() => selectedId = null);
  }

  Future<void> openExamination() async {
    if (selectedId == null) {
      return;
    }
    await ExaminationDialog(registry: widget.registry, conscriptId: selectedId!).open(context);
    refresh();
  }

  Future<void> openAssignment() async {
    if (selectedId == null) {
      return;
    }
    await AssignmentDialog(registry: widget.registry, conscriptId: selectedId!).open(context);
    refresh();
  }

  void showCard() {
    if (selectedId == null) {
      return;
    }
    final c = widget.registry.listConscripts().firstWhere((x) => x.id == selectedId);
    final exams = widget.registry.examinationsOf(selectedId!);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        key: const ValueKey('conscript_card_dialog'),
        title: Text('Карточка: ${c.fullName()}'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text('Категория: ${c.fitness?.displayLetter ?? '—'}', style: Theme.of(context).textTheme.titleMedium),
                Text('Статус: ${c.status.label}'),
                Text('Осмотры', style: Theme.of(context).textTheme.titleSmall),
                if (exams.isEmpty) const Text('Нет осмотров'),
                ...exams.map(
                  (e) => Text(
                    '${e.examDate.toIso8601String().split('T').first}: ${e.doctor.fullName()} — ${e.partialFitness.displayLetter}',
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Закрыть'))],
      ),
    );
  }

  Future<({String address, String education, String specialtyCode})?> _pickExtra({
    String address = '',
    String education = '',
    String specialtyCode = '',
  }) async {
    final addressCtrl = TextEditingController(text: address);
    final eduCtrl = TextEditingController(text: education);
    final vusCtrl = TextEditingController(text: specialtyCode);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Данные призывника'),
        content: spacedDialogBody(
          children: [
            TextField(
              key: const ValueKey('field_address'),
              controller: addressCtrl,
              decoration: const InputDecoration(labelText: 'Адрес'),
            ),
            TextField(
              controller: eduCtrl,
              decoration: const InputDecoration(labelText: 'Образование'),
            ),
            TextField(
              key: const ValueKey('field_vus'),
              controller: vusCtrl,
              decoration: const InputDecoration(labelText: 'ВУС'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('OK')),
        ],
      ),
    );
    if (ok == true) {
      return (address: addressCtrl.text, education: eduCtrl.text, specialtyCode: vusCtrl.text);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    return SectionColumn(
      title: 'Призывники',
      actions: [
        FilledButton.icon(
          key: const ValueKey('conscripts_add'),
          onPressed: add,
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Добавить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('conscripts_edit'),
          onPressed: selectedId == null ? null : edit,
          icon: const Icon(Icons.edit_outlined, size: 20),
          label: const Text('Изменить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('conscripts_remove'),
          onPressed: selectedId == null ? null : remove,
          icon: const Icon(Icons.delete_outline, size: 20),
          label: const Text('Удалить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('conscripts_exam'),
          onPressed: selectedId == null ? null : openExamination,
          icon: const Icon(Icons.medical_services_outlined, size: 20),
          label: const Text('Осмотр'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('conscripts_assign'),
          onPressed: selectedId == null ? null : openAssignment,
          icon: const Icon(Icons.assignment_outlined, size: 20),
          label: const Text('Распределение'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('conscripts_card'),
          onPressed: selectedId == null ? null : showCard,
          icon: const Icon(Icons.badge_outlined, size: 20),
          label: const Text('Карточка'),
        ),
      ],
      body: EntityListCard(
        listKey: const ValueKey('conscripts_list'),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final c = items[index];
          final selected = selectedId == c.id;
          return ListTile(
            key: ValueKey('conscript_${c.id}'),
            selected: selected,
            leading: LeadingMark.letter(nameInitial(c.fullName())),
            title: Text(c.fullName()),
            subtitle: Text(
              '${c.status.label}, категория ${c.fitness?.displayLetter ?? '—'}, ВУС: ${c.specialtyCode.isEmpty ? '—' : c.specialtyCode}',
            ),
            onTap: () => setState(() => selectedId = c.id),
          );
        },
      ),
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
