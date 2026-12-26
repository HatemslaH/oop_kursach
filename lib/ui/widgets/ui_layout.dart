import 'package:material_ui/material_ui.dart';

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

/// Список сущностей в карточке: пустое состояние или строки с разделителями.
class EntityListCard extends StatelessWidget {
  const EntityListCard({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.listKey,
    this.emptyText = 'Список пуст',
  });

  final int itemCount;
  final NullableIndexedWidgetBuilder itemBuilder;
  final Key? listKey;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: itemCount == 0
          ? Center(
              key: listKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.inbox_outlined, size: 40, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(height: 12),
                  Text(
                    emptyText,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            )
          : ListView.separated(
              key: listKey,
              itemCount: itemCount,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: itemBuilder,
            ),
    );
  }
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
