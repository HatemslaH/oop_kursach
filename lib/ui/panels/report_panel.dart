import 'package:flutter/material.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/application/i_observer.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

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
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Отчёты', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            FilledButton(
              key: const ValueKey('report_unassigned'),
              onPressed: showUnassigned,
              child: const Text('Годные нераспределённые'),
            ),
            FilledButton(
              key: const ValueKey('report_occupancy'),
              onPressed: showOccupancy,
              child: const Text('Заполненность мест'),
            ),
            FilledButton(
              key: const ValueKey('report_card'),
              onPressed: () {
                final list = widget.registry.listConscripts();
                if (list.isNotEmpty) {
                  showCard(list.first.id);
                }
              },
              child: const Text('Карточка первого призывника'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: _ReportBody(kind: _kind, registry: widget.registry, cardConscriptId: _cardConscriptId),
        ),
      ],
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
        return const Center(child: Text('Выберите отчёт'));
      case _ReportKind.unassigned:
        final items = registry.unassignedFitConscripts();
        return ListView(
          key: const ValueKey('report_unassigned_list'),
          children: items
              .map((c) => ListTile(title: Text(c.fullName()), subtitle: Text('ВУС: ${c.specialtyCode}')))
              .toList(),
        );
      case _ReportKind.occupancy:
        final posts = registry.allPosts();
        return ListView.builder(
          key: const ValueKey('report_occupancy_list'),
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final p = posts[index];
            final unit = registry.listUnits().where((u) => u.id == p.unitId).firstOrNull;
            return ListTile(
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
        return ListView(
          key: const ValueKey('report_card_body'),
          children: [
            Text(c.fullName(), style: Theme.of(context).textTheme.titleLarge),
            Text('Категория: ${c.fitness?.displayLetter ?? '—'}'),
            const SizedBox(height: 8),
            const Text('Осмотры:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...exams.map((e) => Text('${e.doctor.fullName()}: ${e.partialFitness.displayLetter} — ${e.conclusion}')),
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
