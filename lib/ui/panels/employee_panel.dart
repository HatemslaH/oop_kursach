import 'package:flutter/material.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';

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

  Future<void> add() async {
    final person = await showPersonFieldsDialog(context: context, title: 'Новый сотрудник');
    if (person == null || !mounted) {
      return;
    }
    final role = await _pickRole();
    if (role == null) {
      return;
    }
    final phone = await _pickPhone();
    if (phone == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.addEmployee(
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        role: role,
        phone: phone,
      ),
    );
    setState(() {});
  }

  Future<void> edit() async {
    final employee = _items().where((e) => e.id == selectedId).firstOrNull;
    if (employee == null) {
      return;
    }
    final person = await showPersonFieldsDialog(
      context: context,
      title: 'Редактировать сотрудника',
      lastName: employee.lastName,
      firstName: employee.firstName,
      middleName: employee.middleName,
      birthDate: employee.birthDate,
    );
    if (person == null || !mounted) {
      return;
    }
    final role = await _pickRole(initial: employee.role);
    if (role == null) {
      return;
    }
    final phone = await _pickPhone(initial: employee.phone);
    if (phone == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.updateEmployee(
        id: employee.id,
        lastName: person.lastName,
        firstName: person.firstName,
        middleName: person.middleName,
        birthDate: person.birthDate,
        role: role,
        phone: phone,
      ),
    );
    setState(() {});
  }

  Future<void> remove() async {
    if (selectedId == null) {
      return;
    }
    await showOperationResultDialog(context, widget.registry.removeEmployee(selectedId!));
    setState(() => selectedId = null);
  }

  void close() {}

  Future<StaffRole?> _pickRole({StaffRole? initial}) async => showDialog<StaffRole>(
    context: context,
    builder: (context) => SimpleDialog(
      title: const Text('Должность'),
      children: StaffRole.values
          .map((r) => SimpleDialogOption(onPressed: () => Navigator.pop(context, r), child: Text(r.label)))
          .toList(),
    ),
  );

  Future<String?> _pickPhone({String initial = ''}) async {
    final ctrl = TextEditingController(text: initial);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Телефон'),
        content: TextField(key: const ValueKey('field_phone'), controller: ctrl),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('OK')),
        ],
      ),
    );
    if (ok == true) {
      return ctrl.text;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Сотрудники', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            FilledButton(key: const ValueKey('employees_add'), onPressed: add, child: const Text('Добавить')),
            FilledButton.tonal(
              key: const ValueKey('employees_edit'),
              onPressed: selectedId == null ? null : edit,
              child: const Text('Изменить'),
            ),
            FilledButton.tonal(
              key: const ValueKey('employees_remove'),
              onPressed: selectedId == null ? null : remove,
              child: const Text('Удалить'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            key: const ValueKey('employees_list'),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final e = items[index];
              final selected = selectedId == e.id;
              return ListTile(
                key: ValueKey('employee_${e.id}'),
                selected: selected,
                selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
                title: Text(e.fullName()),
                subtitle: Text('${e.role.label}, ${e.phone}'),
                onTap: () => setState(() => selectedId = e.id),
              );
            },
          ),
        ),
      ],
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
