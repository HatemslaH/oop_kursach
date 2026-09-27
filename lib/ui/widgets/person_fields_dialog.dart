import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
    builder: (context) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const ValueKey('field_lastName'),
                controller: lastNameCtrl,
                decoration: const InputDecoration(labelText: 'Фамилия'),
              ),
              TextField(
                key: const ValueKey('field_firstName'),
                controller: firstNameCtrl,
                decoration: const InputDecoration(labelText: 'Имя'),
              ),
              TextField(
                controller: middleNameCtrl,
                decoration: const InputDecoration(labelText: 'Отчество'),
              ),
              ListTile(
                title: Text('Дата рождения: ${DateFormat('dd.MM.yyyy').format(selectedDate)}'),
                trailing: IconButton(
                  key: const ValueKey('btn_pick_birthDate'),
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      selectedDate = picked;
                      (context as Element).markNeedsBuild();
                    }
                  },
                ),
              ),
            ],
          ),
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
  );
}
