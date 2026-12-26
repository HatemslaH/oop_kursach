import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/operation_result.dart';

/// Модальный диалог результата операции (без SnackBar — не перекрывает скриншоты при навигации).
Future<void> showOperationResultDialog(BuildContext context, OperationResult result) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (dialogContext) {
    final scheme = Theme.of(dialogContext).colorScheme;
    final tone = result.success ? scheme.primary : scheme.error;
    return AlertDialog(
      key: ValueKey('operation_result_${result.success}'),
      icon: Icon(result.success ? Icons.check_circle_outline : Icons.error_outline, color: tone, size: 36),
      title: Text(result.success ? 'Готово' : 'Ошибка', style: TextStyle(color: tone)),
      content: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 320, maxWidth: 440),
        child: Text(result.message),
      ),
      actions: [
        FilledButton(
          key: const ValueKey('operation_result_ok'),
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('OK'),
        ),
      ],
    );
  },
);
