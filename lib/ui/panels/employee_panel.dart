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
      contentPadding: const EdgeInsets.fromLTRB(8, 12, 8, 16),
      children: StaffRole.values
          .map(
            (r) => SimpleDialogOption(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              onPressed: () => Navigator.pop(context, r),
              child: Text(r.label),
            ),
          )
          .toList(),
    ),
  );

  Future<String?> _pickPhone({String initial = ''}) async {
    final ctrl = TextEditingController(text: initial);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Телефон'),
        content: SizedBox(
          width: 360,
          child: TextField(
            key: const ValueKey('field_phone'),
            controller: ctrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Телефон'),
          ),
        ),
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
    return SectionColumn(
      title: 'Сотрудники',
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
        itemBuilder: (context, index) {
          final e = items[index];
          final selected = selectedId == e.id;
          return ListTile(
            key: ValueKey('employee_${e.id}'),
            selected: selected,
            leading: LeadingMark.letter(nameInitial(e.fullName())),
            title: Text(e.fullName()),
            subtitle: Text('${e.role.label}, ${e.phone}'),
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
