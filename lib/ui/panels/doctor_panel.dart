import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/person_list_section.dart';

class DoctorPanel extends StatefulWidget {
  const DoctorPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<DoctorPanel> createState() => DoctorPanelState();
}

class DoctorPanelState extends State<DoctorPanel> {
  int? selectedId;
  String _query = '';

  void show() => setState(() {});

  List<Doctor> _items() => widget.registry.listDoctors();

  Doctor? get _selectedDoctor => _items().where((person) => person.id == selectedId).firstOrNull;

  Future<void> add() => _form();

  Future<void> edit() async {
    final item = _selectedDoctor;
    if (item != null) {
      await _form(item);
    }
  }

  Future<void> _form([Doctor? existing]) async {
    var specialty = existing?.specialty ?? DoctorSpecialty.therapist;
    var years = '${existing?.yearsOfPractice ?? 0}';

    final result = await showPersonFieldsDialog(
      context: context,
      title: existing == null ? 'Новый врач' : 'Редактировать врача',
      person: existing,
      fields: [
        DropdownButtonFormField<DoctorSpecialty>(
          initialValue: specialty,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Специальность'),
          items: DoctorSpecialty.values.map((r) => DropdownMenuItem(value: r, child: Text(r.label))).toList(),
          onChanged: (v) => specialty = v ?? specialty,
        ),
        TextFormField(
          key: const ValueKey('field_years'),
          initialValue: years,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Стаж в годах'),
          onChanged: (v) => years = v,
          validator: (v) => (int.tryParse(v!) ?? -1) < 0 ? 'Введите целое число от 0' : null,
        ),
      ],
      save: (person) => existing == null
          ? widget.registry.addDoctor(
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              specialty: specialty,
              yearsOfPractice: int.parse(years),
            )
          : widget.registry.updateDoctor(
              id: existing.id,
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              specialty: specialty,
              yearsOfPractice: int.parse(years),
            ),
    );
    if (result == null || !mounted) {
      return;
    }
    setState(() => _query = '');
    await showOperationFeedback(context, result);
  }

  Future<void> remove() async {
    final item = _selectedDoctor;
    if (item == null || !await confirmRemoval(context, item.fullName()) || !mounted) {
      return;
    }
    final result = widget.registry.removeDoctor(item.id);
    if (result.success) {
      setState(() => selectedId = null);
    }
    await showOperationFeedback(context, result);
  }

  void close() {}

  @override
  Widget build(BuildContext context) => PersonListSection<Doctor>(
    keyPrefix: 'doctor',
    title: 'Врачи медкомиссии',
    searchHint: 'ФИО или специальность',
    emptyText: 'Добавьте первого врача',
    people: _items(),
    searchText: (doctor) => '${doctor.fullName()} ${doctor.specialty.label}',
    subtitle: (doctor) => '${doctor.specialty.label}, стаж ${doctor.yearsOfPractice} лет',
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
  );
}
