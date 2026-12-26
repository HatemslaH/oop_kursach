import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/operation_result.dart';

Future<void> showOperationFeedback(BuildContext context, OperationResult result) async {
  final scheme = Theme.of(context).colorScheme;
  if (result.success) {
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          width: MediaQuery.sizeOf(context).width > 550 ? 440 : null,
          duration: const Duration(seconds: 2),
          showCloseIcon: true,
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: scheme.onInverseSurface),
              const SizedBox(width: 12),
              Expanded(child: Text(result.message)),
            ],
          ),
        ),
      );
    return;
  }
  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      icon: Icon(Icons.error_outline, color: scheme.error),
      title: const Text('Не удалось выполнить действие'),
      content: Text(result.message),
      actions: [
        FilledButton(
          key: const ValueKey('operation_result_ok'),
          onPressed: () => Navigator.pop(context),
          child: const Text('Понятно'),
        ),
      ],
    ),
  );
}

Future<bool> confirmRemoval(BuildContext context, String name) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Удалить запись?'),
        content: Text('«$name»\nВосстановить запись после удаления не получится.'),
        actions: [
          TextButton(autofocus: true, onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(
            key: const ValueKey('confirm_remove'),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    ) ??
    false;
