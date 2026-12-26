import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/employee.dart';
import 'package:oop_kursach/domain/enums/staff_role.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/person_fields_dialog.dart';
import 'package:oop_kursach/ui/widgets/person_list_section.dart';

/// Панель сотрудников (Ф2).
class EmployeePanel extends StatefulWidget {
  const EmployeePanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<EmployeePanel> createState() => EmployeePanelState();
}

class EmployeePanelState extends State<EmployeePanel> {
  int? selectedId;
  String _query = '';

  void show() => setState(() {});

  List<Employee> _items() => widget.registry.listEmployees();

  Employee? get _selectedEmployee => _items().where((person) => person.id == selectedId).firstOrNull;

  Future<void> add() => _form();

  Future<void> edit() async {
    final item = _selectedEmployee;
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
    setState(() => _query = '');
    await showOperationFeedback(context, result);
  }

  Future<void> remove() async {
    final item = _selectedEmployee;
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
  Widget build(BuildContext context) => PersonListSection<Employee>(
    keyPrefix: 'employee',
    title: 'Сотрудники',
    searchHint: 'ФИО, должность или телефон',
    emptyText: 'Добавьте первого сотрудника',
    people: _items(),
    searchText: (employee) => '${employee.fullName()} ${employee.role.label} ${employee.phone}',
    subtitle: (employee) => [employee.role.label, if (employee.phone.isNotEmpty) employee.phone].join(' · '),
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
