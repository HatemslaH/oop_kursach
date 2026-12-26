import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class PersonFieldsResult {
  PersonFieldsResult({
    required this.lastName,
    required this.firstName,
    required this.middleName,
    required this.birthDate,
  });

  final String lastName;
  final String firstName;
  final String middleName;
  final DateTime birthDate;
}

Future<PersonFieldsResult?> showPersonFieldsDialog({
  required BuildContext context,
  required String title,
  String lastName = '',
  String firstName = '',
  String middleName = '',
  DateTime? birthDate,
}) {
  final lastNameCtrl = TextEditingController(text: lastName);
  final firstNameCtrl = TextEditingController(text: firstName);
  final middleNameCtrl = TextEditingController(text: middleName);
  var selectedDate = birthDate ?? DateTime(2004, 1, 1);

  return showDialog<PersonFieldsResult>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setLocal) => AlertDialog(
        title: Text(title),
        content: spacedDialogBody(
          children: [
            TextField(
              key: const ValueKey('field_lastName'),
              controller: lastNameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Фамилия'),
            ),
            TextField(
              key: const ValueKey('field_firstName'),
              controller: firstNameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Имя'),
            ),
            TextField(
              controller: middleNameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Отчество'),
            ),
            InputDecorator(
              decoration: InputDecoration(
                labelText: 'Дата рождения',
                suffixIcon: IconButton(
                  key: const ValueKey('btn_pick_birthDate'),
                  tooltip: 'Выбрать дату',
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setLocal(() => selectedDate = picked);
                    }
                  },
                ),
              ),
              child: Align(alignment: Alignment.centerLeft, child: Text(DateFormat('dd.MM.yyyy').format(selectedDate))),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Отмена')),
          FilledButton(
            key: const ValueKey('btn_dialog_ok'),
            onPressed: () {
              Navigator.pop(
                context,
                PersonFieldsResult(
                  lastName: lastNameCtrl.text,
                  firstName: firstNameCtrl.text,
                  middleName: middleNameCtrl.text,
                  birthDate: selectedDate,
                ),
              );
            },
            child: const Text('OK'),
          ),
        ],
      ),
    ),
  );
}
