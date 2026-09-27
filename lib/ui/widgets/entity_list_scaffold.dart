import 'package:flutter/material.dart';
import 'package:oop_kursach/application/operation_result.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';

typedef EntityRowBuilder<T> = Widget Function(T item, bool selected);
typedef EntityFormCallback<T> = Future<OperationResult> Function(T? existing);

class EntityListScaffold<T> extends StatefulWidget {
  const EntityListScaffold({
    super.key,
    required this.title,
    required this.items,
    required this.rowBuilder,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
    this.selectedId,
    this.onSelect,
    this.extraActions = const [],
    this.listKey,
  });

  final String title;
  final List<T> items;
  final EntityRowBuilder<T> rowBuilder;
  final EntityFormCallback<T> onAdd;
  final Future<OperationResult> Function(T item) onEdit;
  final Future<OperationResult> Function(T item) onRemove;
  final int? selectedId;
  final void Function(int? id)? onSelect;
  final List<Widget> extraActions;
  final Key? listKey;

  @override
  State<EntityListScaffold<T>> createState() => _EntityListScaffoldState<T>();
}

class _EntityListScaffoldState<T> extends State<EntityListScaffold<T>> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Row(
          children: [
            FilledButton(
              key: const ValueKey('btn_add'),
              onPressed: () async {
                final result = await widget.onAdd(null);
                if (context.mounted) {
                  showOperationResult(context, result);
                }
              },
              child: const Text('Добавить'),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              key: const ValueKey('btn_edit'),
              onPressed: _selectedIndex == null
                  ? null
                  : () async {
                      final item = widget.items[_selectedIndex!];
                      final result = await widget.onEdit(item);
                      if (context.mounted) {
                        showOperationResult(context, result);
                      }
                    },
              child: const Text('Изменить'),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              key: const ValueKey('btn_remove'),
              onPressed: _selectedIndex == null
                  ? null
                  : () async {
                      final item = widget.items[_selectedIndex!];
                      final result = await widget.onRemove(item);
                      if (context.mounted) {
                        showOperationResult(context, result);
                      }
                    },
              child: const Text('Удалить'),
            ),
            ...widget.extraActions,
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            key: widget.listKey,
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];
              final selected = _selectedIndex == index;
              return InkWell(
                onTap: () {
                  setState(() => _selectedIndex = index);
                  widget.onSelect?.call(widget.selectedId);
                },
                child: Container(
                  color: selected ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.4) : null,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: widget.rowBuilder(item, selected),
                ),
              );
            },
          ),
        ),
      ],
    );
}
