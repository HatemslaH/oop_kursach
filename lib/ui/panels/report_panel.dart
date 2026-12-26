import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

enum _ReportKind { none, unassigned, occupancy, card }

class ReportPanel extends StatefulWidget {
  const ReportPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<ReportPanel> createState() => ReportPanelState();
}

class ReportPanelState extends State<ReportPanel> implements IObserver {
  _ReportKind _kind = _ReportKind.none;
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
        onPressed: showUnassigned,
        icon: const Icon(Icons.person_search_outlined, size: 20),
        label: const Text('Годные нераспределённые'),
      ),
      FilledButton.tonalIcon(
        key: const ValueKey('report_occupancy'),
        onPressed: showOccupancy,
        icon: const Icon(Icons.event_seat_outlined, size: 20),
        label: const Text('Заполненность мест'),
      ),
      FilledButton.tonalIcon(
        key: const ValueKey('report_card'),
        onPressed: widget.registry.listConscripts().isEmpty
            ? null
            : () => showCard(widget.registry.listConscripts().first.id),
        icon: const Icon(Icons.badge_outlined, size: 20),
        label: const Text('Карточка первого призывника'),
      ),
    ],
    body: Card(
      clipBehavior: Clip.antiAlias,
      child: _ReportBody(kind: _kind, registry: widget.registry, cardConscriptId: _cardConscriptId),
    ),
  );
}

class _ReportBody extends StatelessWidget {
  const _ReportBody({required this.kind, required this.registry, required this.cardConscriptId});

  final _ReportKind kind;
  final CommissariatRegistry registry;
  final int? cardConscriptId;

  @override
  Widget build(BuildContext context) {
    switch (kind) {
      case _ReportKind.none:
        final theme = Theme.of(context);
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.assessment_outlined, size: 40, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 12),
              Text(
                'Выберите отчёт',
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        );
      case _ReportKind.unassigned:
        final items = registry.unassignedFitConscripts();
        if (items.isEmpty) {
          return const Center(child: Text('Нет записей'));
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
          return const Center(child: Text('Нет записей'));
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
              subtitle: Text('Всего ${p.slotCount}, свободно ${p.openSlots()}'),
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
        final theme = Theme.of(context);
        return ListView(
          key: const ValueKey('report_card_body'),
          padding: const EdgeInsets.all(24),
          children: [
            Text(c.fullName(), style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Text('Категория: ${c.fitness?.displayLetter ?? '—'}', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('Статус: ${c.status.label}'),
            const SizedBox(height: 20),
            Text('Осмотры', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            if (exams.isEmpty) const Text('Нет осмотров'),
            ...exams.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('${e.doctor.fullName()}: ${e.partialFitness.displayLetter} — ${e.conclusion}'),
              ),
            ),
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
