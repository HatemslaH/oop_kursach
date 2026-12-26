import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

Duration motionDuration(BuildContext context, int milliseconds) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : Duration(milliseconds: milliseconds);

const pagePadding = EdgeInsets.fromLTRB(28, 24, 28, 28);

/// Заголовок раздела, ряд действий и растянутое тело.
class SectionColumn extends StatelessWidget {
  const SectionColumn({
    super.key,
    required this.title,
    required this.actions,
    required this.body,
    this.titleStyle,
    this.search,
  });

  final String title;
  final List<Widget> actions;
  final Widget body;
  final TextStyle? titleStyle;
  final Widget? search;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    primary: false,
    slivers: [
      SliverToBoxAdapter(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final heading = Text(title, style: titleStyle ?? Theme.of(context).textTheme.headlineSmall);
            if (search == null) {
              return heading;
            }
            if (constraints.maxWidth < 680) {
              return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: [heading, search!]);
            }
            return Row(
              children: [
                Expanded(child: heading),
                SizedBox(width: 360, child: search),
              ],
            );
          },
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        sliver: SliverToBoxAdapter(child: Wrap(spacing: 8, runSpacing: 6, children: actions)),
      ),
      SliverLayoutBuilder(
        builder: (context, constraints) {
          final remaining = constraints.viewportMainAxisExtent - constraints.precedingScrollExtent;
          return SliverToBoxAdapter(
            child: SizedBox(height: remaining < 160 ? 160 : remaining, child: body),
          );
        },
      ),
    ],
  );
}

/// Меняет содержимое панели, исключая уходящий экран из управления.
class PanelTransition extends StatelessWidget {
  const PanelTransition({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: AnimatedSwitcher(
      duration: motionDuration(context, 240),
      reverseDuration: motionDuration(context, 140),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        fit: StackFit.expand,
        children: [
          for (final old in previous)
            ExcludeFocus(
              child: IgnorePointer(child: ExcludeSemantics(child: old)),
            ),
          ?current,
        ],
      ),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(begin: const Offset(0.035, 0), end: Offset.zero).animate(animation),
          child: child,
        ),
      ),
      child: child,
    ),
  );
}

List<Widget> entityActions({
  required String keyPrefix,
  required VoidCallback? onAdd,
  required VoidCallback? onEdit,
  required VoidCallback? onRemove,
}) => [
  FilledButton.icon(
    key: ValueKey('${keyPrefix}_add'),
    onPressed: onAdd,
    icon: const Icon(Icons.add, size: 20),
    label: const Text('Добавить'),
  ),
  FilledButton.tonalIcon(
    key: ValueKey('${keyPrefix}_edit'),
    onPressed: onEdit,
    icon: const Icon(Icons.edit_outlined, size: 20),
    label: const Text('Изменить'),
  ),
  FilledButton.tonalIcon(
    key: ValueKey('${keyPrefix}_remove'),
    onPressed: onRemove,
    icon: const Icon(Icons.delete_outline, size: 20),
    label: const Text('Удалить'),
  ),
];

class EntityListCard extends StatefulWidget {
  const EntityListCard({
    super.key,
    required this.ids,
    required this.itemBuilder,
    required this.listKey,
    required this.emptyText,
  });
  final List<int> ids;
  final IndexedWidgetBuilder itemBuilder;
  final Key listKey;
  final String emptyText;
  @override
  State<EntityListCard> createState() => _EntityListCardState();
}

class _EntityListCardState extends State<EntityListCard> {
  var _listKey = GlobalKey<AnimatedListState>();
  bool _bulkChange = false;

  @override
  void didUpdateWidget(EntityListCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final before = oldWidget.ids;
    final after = widget.ids;
    if (listEquals(before, after)) {
      return;
    }
    final retained = before.toSet().intersection(after.toSet());
    // При массовой фильтрации не запускаем сотни контроллеров одновременно.
    if (before.length + after.length - 2 * retained.length > 80) {
      _bulkChange = true;
      _listKey = GlobalKey<AnimatedListState>();
      return;
    }
    final list = _listKey.currentState!;
    final duration = motionDuration(context, 210);
    for (var i = before.length - 1; i >= 0; i--) {
      if (!retained.contains(before[i])) {
        final index = i;
        list.removeItem(
          index,
          (context, animation) => ExcludeFocus(
            child: IgnorePointer(child: ExcludeSemantics(child: _row(oldWidget, index, animation))),
          ),
          duration: duration,
        );
      }
    }
    for (var i = 0; i < after.length; i++) {
      if (!retained.contains(after[i])) {
        list.insertItem(i, duration: duration);
      }
    }
  }

  Widget _row(EntityListCard source, int index, Animation<double> animation) {
    final progress = animation.drive(CurveTween(curve: Curves.easeInOutCubic));
    return SizeTransition(
      sizeFactor: progress,
      child: FadeTransition(
        opacity: progress,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.22), end: Offset.zero).animate(progress),
          child: Column(
            children: [source.itemBuilder(context, index), if (index < source.ids.length - 1) const Divider(height: 1)],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        key: widget.listKey,
        fit: StackFit.expand,
        children: [
          TweenAnimationBuilder<double>(
            key: ObjectKey(_listKey),
            duration: motionDuration(context, 180),
            tween: Tween(begin: _bulkChange ? 0.0 : 1.0, end: 1),
            builder: (context, value, child) => Opacity(opacity: value, child: child),
            child: AnimatedList(
              key: _listKey,
              primary: false,
              initialItemCount: widget.ids.length,
              itemBuilder: (context, index, animation) => _row(widget, index, animation),
            ),
          ),
          IgnorePointer(
            child: AnimatedSwitcher(
              duration: motionDuration(context, 200),
              child: widget.ids.isNotEmpty
                  ? null
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.inbox_outlined, size: 40, color: theme.colorScheme.onSurfaceVariant),
                        const SizedBox(height: 12),
                        Text(
                          widget.emptyText,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class SelectionMark extends StatelessWidget {
  const SelectionMark(this.selected, {super.key});
  final bool selected;
  @override
  Widget build(BuildContext context) => AnimatedScale(
    duration: motionDuration(context, 220),
    curve: Curves.easeOutBack,
    scale: selected ? 1 : 0,
    child: const Icon(Icons.check_circle),
  );
}

String nameInitial(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) {
    return '?';
  }
  return trimmed[0];
}

/// Круглая метка строки: буква или иконка.
class LeadingMark extends StatelessWidget {
  const LeadingMark.letter(this.letter, {super.key}) : icon = null;

  const LeadingMark.icon(this.icon, {super.key}) : letter = null;

  final String? letter;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: 18,
      backgroundColor: scheme.secondaryContainer,
      foregroundColor: scheme.primary,
      child: icon != null
          ? Icon(icon, size: 20)
          : Text(letter ?? '?', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
    );
  }
}

/// Поля диалога одной ширины и с одинаковым вертикальным шагом.
Widget spacedDialogBody({required List<Widget> children, double width = 460}) => SizedBox(
  width: width,
  child: SingleChildScrollView(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: children,
    ),
  ),
);

bool matchesSearch(String text, String query) {
  String normalize(String value) => value.toLowerCase().replaceAll('ё', 'е');
  final haystack = normalize(text);
  return normalize(query.trim()).split(RegExp(r'\s+')).every(haystack.contains);
}

class ListSearch extends StatefulWidget {
  const ListSearch({
    super.key,
    required this.query,
    required this.hint,
    required this.count,
    required this.total,
    required this.onChanged,
  });
  final String query, hint;
  final int count, total;
  final ValueChanged<String> onChanged;
  @override
  State<ListSearch> createState() => _ListSearchState();
}

class _ListSearchState extends State<ListSearch> {
  late final _controller = TextEditingController(text: widget.query);
  @override
  void didUpdateWidget(ListSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query != _controller.text) {
      _controller.text = widget.query;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    key: const ValueKey('list_search'),
    controller: _controller,
    onChanged: widget.onChanged,
    decoration: InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      prefixIcon: const Icon(Icons.search, size: 21),
      hintText: widget.hint,
      hintStyle: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      suffixIcon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.query.isEmpty ? '${widget.total}' : '${widget.count} из ${widget.total}',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          if (widget.query.isNotEmpty)
            IconButton(
              tooltip: 'Очистить поиск',
              onPressed: () {
                _controller.clear();
                widget.onChanged('');
              },
              icon: const Icon(Icons.close, size: 18),
            )
          else
            const SizedBox(width: 14),
        ],
      ),
    ),
  );
}
