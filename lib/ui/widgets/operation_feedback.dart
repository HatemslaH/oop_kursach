import 'package:flutter/material.dart';
import 'package:oop_kursach/application/operation_result.dart';

/// Модальный диалог результата операции (без SnackBar — не перекрывает скриншоты при навигации).
Future<void> showOperationResultDialog(BuildContext context, OperationResult result) {
  final titleColor = result.success ? Colors.green.shade700 : Colors.red.shade700;
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      key: ValueKey('operation_result_${result.success}'),
      title: Text(result.success ? 'Готово' : 'Ошибка', style: TextStyle(color: titleColor)),
      content: Text(result.message),
      actions: [
        FilledButton(
          key: const ValueKey('operation_result_ok'),
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
