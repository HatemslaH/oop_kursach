import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/domain/entities/person.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

typedef PersonFields = ({String lastName, String firstName, String middleName, DateTime birthDate});

Future<OperationResult?> showPersonFieldsDialog({
  required BuildContext context,
  required String title,
  required Person? person,
  required List<Widget> fields,
  required OperationResult Function(PersonFields) save,
}) {
  final form = GlobalKey<FormState>();
  var lastName = person?.lastName ?? '';
  var firstName = person?.firstName ?? '';
  var middleName = person?.middleName ?? '';
  var date = person?.birthDate ?? DateTime(2004);
  String? error;
  return showDialog<OperationResult>(
    context: context,
    barrierDismissible: false,
    builder: (context) => StatefulBuilder(
      builder: (context, setLocal) => AlertDialog(
        title: Text(title),
        content: Form(
          key: form,
          child: spacedDialogBody(
            children: [
              TextFormField(
                key: const ValueKey('field_lastName'),
                initialValue: lastName,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Фамилия'),
                onChanged: (v) => lastName = v,
                validator: (v) => v!.trim().isEmpty ? 'Введите фамилию' : null,
              ),
              TextFormField(
                key: const ValueKey('field_firstName'),
                initialValue: firstName,
                decoration: const InputDecoration(labelText: 'Имя'),
                onChanged: (v) => firstName = v,
                validator: (v) => v!.trim().isEmpty ? 'Введите имя' : null,
              ),
              TextFormField(
                key: const ValueKey('field_middleName'),
                initialValue: middleName,
                decoration: const InputDecoration(labelText: 'Отчество'),
                onChanged: (v) => middleName = v,
              ),
              InkWell(
                key: const ValueKey('btn_pick_birthDate'),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: date.isBefore(DateTime(1950)) ? date : DateTime(1950),
                    lastDate: DateTime.now(),
                    helpText: 'Дата рождения',
                    cancelText: 'Отмена',
                    confirmText: 'Выбрать',
                  );
                  if (picked != null && context.mounted) {
                    setLocal(() => date = picked);
                  }
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Дата рождения',
                    suffixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  child: Text(DateFormat('dd.MM.yyyy').format(date)),
                ),
              ),
              const Divider(),
              ...fields,
            ],
          ),
        ),
        actions: [
          if (error != null) Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Отмена')),
          FilledButton(
            key: const ValueKey('btn_dialog_ok'),
            onPressed: () {
              final invalid = form.currentState!.validateGranularly();
              if (invalid.isNotEmpty) {
                Scrollable.ensureVisible(invalid.first.context);
                return;
              }
              final result = save((lastName: lastName, firstName: firstName, middleName: middleName, birthDate: date));
              if (result.success) {
                Navigator.pop(context, result);
              } else {
                setLocal(() => error = result.message);
              }
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    ),
  );
}
