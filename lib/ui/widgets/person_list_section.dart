import 'package:material_ui/material_ui.dart';

import 'package:oop_kursach/domain/entities/person.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

class PersonListSection<T extends Person> extends StatelessWidget {
  const PersonListSection({
    super.key,
    required this.keyPrefix,
    required this.title,
    required this.searchHint,
    required this.emptyText,
    required this.people,
    required this.searchText,
    required this.subtitle,
    required this.query,
    required this.selectedId,
    required this.onQueryChanged,
    required this.onSelect,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
    this.extraActions = const [],
  });

  final String keyPrefix;
  final String title;
  final String searchHint;
  final String emptyText;
  final List<T> people;
  final String Function(T) searchText;
  final String Function(T) subtitle;

  final String query;
  final int? selectedId;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;
  final VoidCallback onEdit;
  final VoidCallback onRemove;
  final List<Widget> extraActions;

  @override
  Widget build(BuildContext context) {
    final items = people.where((person) => matchesSearch(searchText(person), query)).toList();
    return SectionColumn(
      title: title,
      search: ListSearch(
        query: query,
        hint: searchHint,
        count: items.length,
        total: people.length,
        onChanged: onQueryChanged,
      ),
      actions: [
        ...entityActions(
          keyPrefix: '${keyPrefix}s',
          onAdd: onAdd,
          onEdit: selectedId == null ? null : onEdit,
          onRemove: selectedId == null ? null : onRemove,
        ),
        ...extraActions,
      ],
      body: EntityListCard(
        listKey: ValueKey('${keyPrefix}s_list'),
        ids: items.map((item) => item.id).toList(),
        emptyText: people.isEmpty ? emptyText : 'Ничего не найдено. Измените запрос.',
        itemBuilder: (context, index) {
          final person = items[index];
          final selected = selectedId == person.id;
          final fullName = person.fullName();
          return ListTile(
            key: ValueKey('${keyPrefix}_${person.id}'),
            selected: selected,
            trailing: SelectionMark(selected),
            leading: LeadingMark.letter(nameInitial(fullName)),
            title: Text(fullName),
            subtitle: Text(subtitle(person)),
            onTap: () => onSelect(person.id),
          );
        },
      ),
    );
  }
}
