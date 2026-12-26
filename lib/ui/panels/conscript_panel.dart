import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/ui/dialogs/assignment_dialog.dart';
import 'package:oop_kursach/ui/dialogs/examination_dialog.dart';
import 'package:oop_kursach/ui/widgets/conscript_details.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/person_list_section.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class ConscriptPanel extends StatefulWidget {
  const ConscriptPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<ConscriptPanel> createState() => ConscriptPanelState();
}

class ConscriptPanelState extends State<ConscriptPanel> implements IObserver {
  int? selectedId;
  String _query = '';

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

  Conscript? get _selectedConscript => _items().where((person) => person.id == selectedId).firstOrNull;

  Future<void> add() => _form();

  Future<void> edit() async {
    final item = _selectedConscript;
    if (item != null) {
      await _form(item);
    }
  }

  Future<void> _form([Conscript? existing]) async {
    var address = existing?.address ?? '';
    var education = existing?.education ?? '';
    var specialtyCode = existing?.specialtyCode ?? '';

    final result = await showPersonFieldsDialog(
      context: context,
      title: existing == null ? 'Новый призывник' : 'Редактировать призывника',
      person: existing,
      fields: [
        TextFormField(
          key: const ValueKey('field_address'),
          initialValue: address,
          decoration: const InputDecoration(labelText: 'Адрес'),
          onChanged: (v) => address = v,
        ),
        TextFormField(
          initialValue: education,
          decoration: const InputDecoration(labelText: 'Образование'),
          onChanged: (v) => education = v,
        ),
        TextFormField(
          key: const ValueKey('field_vus'),
          initialValue: specialtyCode,
          decoration: const InputDecoration(labelText: 'ВУС'),
          onChanged: (v) => specialtyCode = v,
        ),
      ],
      save: (person) => existing == null
          ? widget.registry.addConscript(
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              address: address,
              education: education,
              specialtyCode: specialtyCode,
            )
          : widget.registry.updateConscript(
              id: existing.id,
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              address: address,
              education: education,
              specialtyCode: specialtyCode,
            ),
    );
    if (result == null || !mounted) {
      return;
    }
    setState(() => _query = '');
    await showOperationFeedback(context, result);
  }

  Future<void> remove() async {
    final item = _selectedConscript;
    if (item == null || !await confirmRemoval(context, item.fullName()) || !mounted) {
      return;
    }
    final result = widget.registry.removeConscript(item.id);
    if (result.success) {
      setState(() => selectedId = null);
    }
    await showOperationFeedback(context, result);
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
    final conscript = widget.registry.listConscripts().firstWhere((x) => x.id == selectedId);
    final exams = widget.registry.examinationsOf(selectedId!);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        key: const ValueKey('conscript_card_dialog'),
        title: const Text('Карточка призывника'),
        content: spacedDialogBody(
          width: 520,
          children: [
            Text(conscript.fullName(), style: Theme.of(context).textTheme.titleLarge),
            ConscriptDetails(person: conscript, exams: exams),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Закрыть'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => PersonListSection<Conscript>(
    keyPrefix: 'conscript',
    title: 'Призывники',
    searchHint: 'ФИО, ВУС или статус',
    emptyText: 'Добавьте первого призывника',
    people: _items(),
    searchText: (conscript) => '${conscript.fullName()} ${conscript.specialtyCode} ${conscript.status.label}',
    subtitle: (conscript) =>
        '${conscript.status.label}, категория ${conscript.fitness?.displayLetter ?? '—'}, '
        'ВУС: ${conscript.specialtyCode.isEmpty ? '—' : conscript.specialtyCode}',
    query: _query,
    selectedId: selectedId,
    onQueryChanged: (value) => setState(() {
      _query = value;
      selectedId = null;
    }),
    onSelect: (id) => setState(() => selectedId = id),
    onAdd: add,
    onEdit: edit,
    onRemove: remove,
    extraActions: [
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
  );
}
