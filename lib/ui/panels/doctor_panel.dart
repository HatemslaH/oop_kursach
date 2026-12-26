import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/doctor.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class DoctorPanel extends StatefulWidget {
  const DoctorPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<DoctorPanel> createState() => DoctorPanelState();
}

class DoctorPanelState extends State<DoctorPanel> {
  int? selectedId;

  void show() => setState(() {});

  List<Doctor> _items() => widget.registry.listDoctors();

  Future<void> add() async {
    final person = await showPersonFieldsDialog(context: context, title: 'Новый врач');
    if (person == null || !mounted) {
      return;
    }
    final extra = await _pickSpecialtyAndPractice();
    if (extra == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.addDoctor(
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        specialty: extra.specialty,
        yearsOfPractice: extra.years,
      ),
    );
    setState(() {});
  }

  Future<void> edit() async {
    final doctor = _items().where((d) => d.id == selectedId).firstOrNull;
    if (doctor == null) {
      return;
    }
    final person = await showPersonFieldsDialog(
      context: context,
      title: 'Редактировать врача',
      lastName: doctor.lastName,
      firstName: doctor.firstName,
      middleName: doctor.middleName,
      birthDate: doctor.birthDate,
    );
    if (person == null || !mounted) {
      return;
    }
    final extra = await _pickSpecialtyAndPractice(
      initialSpecialty: doctor.specialty,
      initialYears: doctor.yearsOfPractice,
    );
    if (extra == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.updateDoctor(
        id: doctor.id,
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        specialty: extra.specialty,
        yearsOfPractice: extra.years,
      ),
    );
    setState(() {});
  }

  Future<void> remove() async {
    if (selectedId == null) {
      return;
    }
    await showOperationResultDialog(context, widget.registry.removeDoctor(selectedId!));
    setState(() => selectedId = null);
  }

  void close() {}

  Future<({DoctorSpecialty specialty, int years})?> _pickSpecialtyAndPractice({
    DoctorSpecialty? initialSpecialty,
    int initialYears = 0,
  }) async {
    var specialty = initialSpecialty ?? DoctorSpecialty.therapist;
    final yearsCtrl = TextEditingController(text: '$initialYears');
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Специальность и стаж'),
        content: spacedDialogBody(
          width: 420,
          children: [
            DropdownButtonFormField<DoctorSpecialty>(
              initialValue: specialty,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Специальность'),
              items: DoctorSpecialty.values.map((s) => DropdownMenuItem(value: s, child: Text(s.label))).toList(),
              onChanged: (v) => specialty = v ?? specialty,
            ),
            TextField(
              key: const ValueKey('field_years'),
              controller: yearsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Стаж (лет)'),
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
      return (specialty: specialty, years: int.tryParse(yearsCtrl.text) ?? 0);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    return SectionColumn(
      title: 'Врачи медкомиссии',
      actions: [
        FilledButton.icon(
          key: const ValueKey('doctors_add'),
          onPressed: add,
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Добавить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('doctors_edit'),
          onPressed: selectedId == null ? null : edit,
          icon: const Icon(Icons.edit_outlined, size: 20),
          label: const Text('Изменить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('doctors_remove'),
          onPressed: selectedId == null ? null : remove,
          icon: const Icon(Icons.delete_outline, size: 20),
          label: const Text('Удалить'),
        ),
      ],
      body: EntityListCard(
        listKey: const ValueKey('doctors_list'),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final d = items[index];
          final selected = selectedId == d.id;
          return ListTile(
            key: ValueKey('doctor_${d.id}'),
            selected: selected,
            leading: LeadingMark.letter(nameInitial(d.fullName())),
            title: Text(d.fullName()),
            subtitle: Text('${d.specialty.label}, стаж ${d.yearsOfPractice} лет'),
            onTap: () => setState(() => selectedId = d.id),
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
