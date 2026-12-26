import 'package:material_ui/material_ui.dart';

const pagePadding = EdgeInsets.fromLTRB(28, 24, 28, 28);

/// Заголовок раздела, ряд действий и растянутое тело.
class SectionColumn extends StatelessWidget {
  const SectionColumn({super.key, required this.title, required this.actions, required this.body, this.titleStyle});

  final String title;
  final List<Widget> actions;
  final Widget body;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    primary: false,
    slivers: [
      SliverToBoxAdapter(child: Text(title, style: titleStyle ?? Theme.of(context).textTheme.headlineSmall)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        sliver: SliverToBoxAdapter(child: Wrap(spacing: 12, runSpacing: 12, children: actions)),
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
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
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
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: children,
    ),
  ),
);
