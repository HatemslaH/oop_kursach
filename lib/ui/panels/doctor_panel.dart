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

  String _query = '';
  Future<void> add() => _form();
  Future<void> edit() async {
    final item = _items().where((e) => e.id == selectedId).firstOrNull;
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
    setState(() {
      _query = '';
    });
    await showOperationFeedback(context, result);
  }

  Future<void> remove() async {
    final item = _items().where((e) => e.id == selectedId).firstOrNull;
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
  Widget build(BuildContext context) {
    final all = _items();
    final items = all.where((x) => matchesSearch('${x.fullName()} ${x.specialty.label}', _query)).toList();
    return SectionColumn(
      title: 'Врачи медкомиссии',
      search: ListSearch(
        query: _query,
        hint: 'ФИО или специальность',
        count: items.length,
        total: all.length,
        onChanged: (value) => setState(() {
          _query = value;
          selectedId = null;
        }),
      ),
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
        emptyText: all.isEmpty ? 'Добавьте первого врача' : 'Ничего не найдено. Измените запрос.',
        itemBuilder: (context, index) {
          final d = items[index];
          final selected = selectedId == d.id;
          return ListTile(
            key: ValueKey('doctor_${d.id}'),
            selected: selected,
            trailing: selected ? const Icon(Icons.check_circle) : null,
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
