import 'package:flutter/material.dart';
import 'package:oop_kursach/application/operation_result.dart';

void showOperationResult(BuildContext context, OperationResult result) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.showSnackBar(
    SnackBar(
      key: ValueKey('snackbar_${result.success}_${result.message}'),
      content: Text(result.message),
      backgroundColor: result.success ? Colors.green.shade700 : Colors.red.shade700,
    ),
  );
}
