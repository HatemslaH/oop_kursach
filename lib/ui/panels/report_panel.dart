import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/ui/widgets/conscript_details.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

enum _ReportKind { unassigned, occupancy, card }

class ReportPanel extends StatefulWidget {
  const ReportPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<ReportPanel> createState() => ReportPanelState();
}

class ReportPanelState extends State<ReportPanel> implements IObserver {
  _ReportKind _kind = _ReportKind.unassigned;
  int? _cardConscriptId;

  @override
  void initState() {
    super.initState();
    widget.registry.subscribe(this);
  }

  @override
  void dispose() {
    widget.registry.unsubscribe(this);
    super.dispose();
  }

  void show() => refresh();

  void showUnassigned() {
    _kind = _ReportKind.unassigned;
    refresh();
  }

  void showOccupancy() {
    _kind = _ReportKind.occupancy;
    refresh();
  }

  void showCard(int conscriptId) {
    _kind = _ReportKind.card;
    _cardConscriptId = conscriptId;
    refresh();
  }

  @override
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) => SectionColumn(
    title: 'Отчёты',
    actions: [
      FilledButton.tonalIcon(
        key: const ValueKey('report_unassigned'),
        style: _kind == _ReportKind.unassigned
            ? FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              )
            : null,
        onPressed: showUnassigned,
        icon: const Icon(Icons.person_search_outlined, size: 20),
        label: const Text('Годные нераспределённые'),
      ),
      FilledButton.tonalIcon(
        key: const ValueKey('report_occupancy'),
        style: _kind == _ReportKind.occupancy
            ? FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              )
            : null,
        onPressed: showOccupancy,
        icon: const Icon(Icons.event_seat_outlined, size: 20),
        label: const Text('Заполненность мест'),
      ),
      FilledButton.tonalIcon(
        key: const ValueKey('report_card'),
        style: _kind == _ReportKind.card
            ? FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              )
            : null,
        onPressed: widget.registry.listConscripts().isEmpty
            ? null
            : () => showCard(_cardConscriptId ?? widget.registry.listConscripts().first.id),
        icon: const Icon(Icons.badge_outlined, size: 20),
        label: const Text('Карточка призывника'),
      ),
    ],
    body: Card(
      clipBehavior: Clip.antiAlias,
      child: _ReportBody(onSelect: showCard, kind: _kind, registry: widget.registry, cardConscriptId: _cardConscriptId),
    ),
  );
}

class _ReportBody extends StatelessWidget {
  final ValueChanged<int> onSelect;
  const _ReportBody({
    required this.onSelect,
    required this.kind,
    required this.registry,
    required this.cardConscriptId,
  });

  final _ReportKind kind;
  final CommissariatRegistry registry;
  final int? cardConscriptId;

  @override
  Widget build(BuildContext context) {
    switch (kind) {
      case _ReportKind.unassigned:
        final items = registry.unassignedFitConscripts();
        if (items.isEmpty) {
          return const Center(child: Text('Нет годных призывников без распределения', textAlign: TextAlign.center));
        }
        return ListView.separated(
          key: const ValueKey('report_unassigned_list'),
          itemCount: items.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final c = items[index];
            return ListTile(
              leading: LeadingMark.letter(nameInitial(c.fullName())),
              title: Text(c.fullName()),
              subtitle: Text('ВУС: ${c.specialtyCode}'),
            );
          },
        );
      case _ReportKind.occupancy:
        final posts = registry.allPosts();
        if (posts.isEmpty) {
          return const Center(child: Text('В частях пока нет мест службы'));
        }
        return ListView.separated(
          key: const ValueKey('report_occupancy_list'),
          itemCount: posts.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final p = posts[index];
            final unit = registry.listUnits().where((u) => u.id == p.unitId).firstOrNull;
            return ListTile(
              leading: const LeadingMark.icon(Icons.event_seat_outlined),
              title: Text('${unit?.number ?? '?'} — ${p.postTitle}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text('Занято ${p.assignedCount} из ${p.slotCount} · Свободно ${p.openSlots()}'),
                  LinearProgressIndicator(
                    value: p.slotCount > 0 ? p.assignedCount / p.slotCount : 0,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            );
          },
        );
      case _ReportKind.card:
        final id = cardConscriptId;
        if (id == null) {
          return const Text('Призывник не выбран');
        }
        final c = registry.listConscripts().where((x) => x.id == id).firstOrNull;
        if (c == null) {
          return const Text('Призывник не найден');
        }
        final exams = registry.examinationsOf(id);
        return ListView(
          key: const ValueKey('report_card_body'),
          padding: const EdgeInsets.all(24),
          children: [
            DropdownButtonFormField<int>(
              key: const ValueKey('report_person'),
              isExpanded: true,
              initialValue: id,
              decoration: const InputDecoration(labelText: 'Призывник'),
              items: registry
                  .listConscripts()
                  .map(
                    (person) => DropdownMenuItem(
                      value: person.id,
                      child: Text(person.fullName(), overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  onSelect(value);
                }
              },
            ),
            const SizedBox(height: 12),
            ConscriptDetails(person: c, exams: exams),
          ],
        );
    }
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
