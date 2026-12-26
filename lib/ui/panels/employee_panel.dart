import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

/// Панель сотрудников (Ф2).
class EmployeePanel extends StatefulWidget {
  const EmployeePanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<EmployeePanel> createState() => EmployeePanelState();
}

class EmployeePanelState extends State<EmployeePanel> {
  int? selectedId;

  void show() => setState(() {});

  List<Employee> _items() => widget.registry.listEmployees();

  String _query = '';
  Future<void> add() => _form();
  Future<void> edit() async {
    final item = _items().where((e) => e.id == selectedId).firstOrNull;
    if (item != null) {
      await _form(item);
    }
  }

  Future<void> _form([Employee? existing]) async {
    var role = existing?.role;
    var phone = existing?.phone ?? '';

    final result = await showPersonFieldsDialog(
      context: context,
      title: existing == null ? 'Новый сотрудник' : 'Редактировать сотрудника',
      person: existing,
      fields: [
        DropdownButtonFormField<StaffRole>(
          key: const ValueKey('field_role'),
          initialValue: role,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Должность'),
          items: StaffRole.values.map((r) => DropdownMenuItem(value: r, child: Text(r.label))).toList(),
          onChanged: (v) => role = v,
          validator: (v) => v == null ? 'Выберите должность' : null,
        ),
        TextFormField(
          key: const ValueKey('field_phone'),
          initialValue: phone,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'Телефон'),
          onChanged: (v) => phone = v,
        ),
      ],
      save: (person) => existing == null
          ? widget.registry.addEmployee(
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              role: role!,
              phone: phone,
            )
          : widget.registry.updateEmployee(
              id: existing.id,
              lastName: person.lastName,
              firstName: person.firstName,
              middleName: person.middleName,
              birthDate: person.birthDate,
              role: role!,
              phone: phone,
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
    final result = widget.registry.removeEmployee(item.id);
    if (result.success) {
      setState(() => selectedId = null);
    }
    await showOperationFeedback(context, result);
  }

  void close() {}

  @override
  Widget build(BuildContext context) {
    final all = _items();
    final items = all.where((x) => matchesSearch('${x.fullName()} ${x.role.label} ${x.phone}', _query)).toList();
    return SectionColumn(
      title: 'Сотрудники',
      search: ListSearch(
        query: _query,
        hint: 'ФИО, должность или телефон',
        count: items.length,
        total: all.length,
        onChanged: (value) => setState(() {
          _query = value;
          selectedId = null;
        }),
      ),
      actions: [
        FilledButton.icon(
          key: const ValueKey('employees_add'),
          onPressed: add,
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Добавить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('employees_edit'),
          onPressed: selectedId == null ? null : edit,
          icon: const Icon(Icons.edit_outlined, size: 20),
          label: const Text('Изменить'),
        ),
        FilledButton.tonalIcon(
          key: const ValueKey('employees_remove'),
          onPressed: selectedId == null ? null : remove,
          icon: const Icon(Icons.delete_outline, size: 20),
          label: const Text('Удалить'),
        ),
      ],
      body: EntityListCard(
        listKey: const ValueKey('employees_list'),
        itemCount: items.length,
        emptyText: all.isEmpty ? 'Добавьте первого сотрудника' : 'Ничего не найдено. Измените запрос.',
        itemBuilder: (context, index) {
          final e = items[index];
          final selected = selectedId == e.id;
          return ListTile(
            key: ValueKey('employee_${e.id}'),
            selected: selected,
            trailing: selected ? const Icon(Icons.check_circle) : null,
            leading: LeadingMark.letter(nameInitial(e.fullName())),
            title: Text(e.fullName()),
            subtitle: Text([e.role.label, if (e.phone.isNotEmpty) e.phone].join(' · ')),
            onTap: () => setState(() => selectedId = e.id),
          );
        },
      ),
    );
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull {
    final iterator = this.iterator;
    if (iterator.moveNext()) {
      return iterator.current;
    }
    return null;
  }
}
