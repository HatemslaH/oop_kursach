import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/criterion.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class AssignmentDialog implements IObserver {
  AssignmentDialog({required this._registry, required this._conscriptId});

  final CommissariatRegistry _registry;
  final int _conscriptId;

  int? employeeId;
  Criterion criterion = Criterion.byOpenSlots;
  ServiceBranch? branch;
  String orderNumber = '';

  Future<void> open(BuildContext context) {
    _registry.subscribe(this);
    employeeId ??= _registry.listEmployees().firstOrNull?.id;
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => _AssignmentDialogWidget(dialog: this, dialogContext: dialogContext),
    ).whenComplete(() => close());
  }

  Future<void> assign(BuildContext context) async {
    final result = _registry.assign(
      conscriptId: _conscriptId,
      employeeId: employeeId ?? -1,
      orderNumber: orderNumber,
      criterion: criterion,
      branch: branch,
    );
    if (!result.success) {
      await showOperationFeedback(context, result);
    } else {
      _message = result.message;
      refresh();
    }
  }

  String? _message;

  Future<void> cancelAssignment(BuildContext context) async {
    final result = _registry.cancelAssignment(_conscriptId);
    if (!result.success) {
      await showOperationFeedback(context, result);
      return;
    }
    _message = result.message;
    refresh();
  }

  @override
  void refresh() {
    _onRefresh?.call();
  }

  void close() {
    _registry.unsubscribe(this);
  }

  VoidCallback? _onRefresh;
}

class _AssignmentDialogWidget extends StatefulWidget {
  const _AssignmentDialogWidget({required this.dialog, required this.dialogContext});

  final AssignmentDialog dialog;
  final BuildContext dialogContext;

  @override
  State<_AssignmentDialogWidget> createState() => _AssignmentDialogWidgetState();
}

class _AssignmentDialogWidgetState extends State<_AssignmentDialogWidget> {
  late final TextEditingController _orderCtrl;

  @override
  void initState() {
    super.initState();
    widget.dialog._onRefresh = () => setState(() {});
    _orderCtrl = TextEditingController(text: widget.dialog.orderNumber);
  }

  @override
  void dispose() {
    _orderCtrl.dispose();
    widget.dialog._onRefresh = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conscript = widget.dialog._registry.listConscripts().firstWhere((c) => c.id == widget.dialog._conscriptId);
    final employees = widget.dialog._registry.listEmployees();
    return AlertDialog(
      key: const ValueKey('assignment_dialog'),
      title: const Text('Распределение'),
      content: spacedDialogBody(
        width: 520,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(conscript.fullName(), style: Theme.of(context).textTheme.titleMedium),
              if (widget.dialog._message != null)
                Semantics(
                  liveRegion: true,
                  child: Text(widget.dialog._message!, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                ),
              Text('Категория: ${conscript.fitness?.displayLetter ?? '—'}'),
              Text('Статус: ${conscript.status.label}'),
            ],
          ),
          if (conscript.status != ConscriptStatus.assigned) ...[
            if (employees.isEmpty) const Text('Сначала добавьте сотрудника в разделе «Сотрудники».'),
            DropdownButtonFormField<int>(
              key: const ValueKey('assign_employee'),
              initialValue: widget.dialog.employeeId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Сотрудник'),
              items: employees.map((e) => DropdownMenuItem(value: e.id, child: Text(e.fullName()))).toList(),
              onChanged: (v) => setState(() => widget.dialog.employeeId = v),
            ),
            DropdownButtonFormField<Criterion>(
              key: const ValueKey('assign_criterion'),
              initialValue: widget.dialog.criterion,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Критерий'),
              items: Criterion.values.map((c) => DropdownMenuItem(value: c, child: Text(c.label))).toList(),
              onChanged: (v) => setState(() => widget.dialog.criterion = v ?? widget.dialog.criterion),
            ),
            if (widget.dialog.criterion == Criterion.byBranch)
              DropdownButtonFormField<ServiceBranch>(
                key: const ValueKey('assign_branch'),
                initialValue: widget.dialog.branch,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Род войск'),
                items: ServiceBranch.values.map((b) => DropdownMenuItem(value: b, child: Text(b.label))).toList(),
                onChanged: (v) => setState(() => widget.dialog.branch = v),
              ),
            TextField(
              key: const ValueKey('assign_order'),
              controller: _orderCtrl,
              decoration: const InputDecoration(labelText: 'Номер приказа'),
              onChanged: (v) => widget.dialog.orderNumber = v,
            ),
          ],
        ],
      ),
      actions: [
        if (conscript.status == ConscriptStatus.assigned)
          TextButton(
            key: const ValueKey('assign_cancel_assignment'),
            style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
            onPressed: () => widget.dialog.cancelAssignment(widget.dialogContext),
            child: const Text('Отменить распределение'),
          ),
        TextButton(onPressed: () => Navigator.pop(widget.dialogContext), child: const Text('Закрыть')),
        if (conscript.status != ConscriptStatus.assigned)
          FilledButton(
            key: const ValueKey('assign_confirm'),
            onPressed: employees.isEmpty ? null : () => widget.dialog.assign(widget.dialogContext),
            child: const Text('Распределить'),
          ),
      ],
    );
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull {
    final it = iterator;
    if (it.moveNext()) {
      return it.current;
    }
    return null;
  }
}
