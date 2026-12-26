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
      LayoutBuilder(
        builder: (context, constraints) {
          final scheme = Theme.of(context).colorScheme;
          final small = constraints.maxWidth < 720;
          final first = widget.registry.listConscripts().firstOrNull;
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border.all(color: scheme.outlineVariant),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: AnimatedAlign(
                        alignment: Alignment(_kind.index - 1.0, 0),
                        curve: Curves.easeInOutCubic,
                        duration: motionDuration(context, 230),
                        child: FractionallySizedBox(
                          widthFactor: 1 / _ReportKind.values.length,
                          heightFactor: 1,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ),
                    ClipPath(
                      clipper: const _SegmentClipper(),
                      child: SegmentedButton<_ReportKind>(
                        expandedInsets: EdgeInsets.zero,
                        selected: {_kind},
                        style: SegmentedButton.styleFrom(
                          selectedBackgroundColor: Colors.transparent,
                          selectedForegroundColor: scheme.onPrimaryContainer,
                          backgroundColor: Colors.transparent,
                          foregroundColor: scheme.onSurfaceVariant,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          minimumSize: const Size(0, 48),
                          padding: EdgeInsets.symmetric(horizontal: small ? 4 : 8),
                        ),
                        showSelectedIcon: !small,
                        segments: [
                          ButtonSegment(
                            value: _ReportKind.unassigned,
                            tooltip: small ? 'Годные без распределения' : null,
                            label: Text(
                              small ? 'Годные' : 'Годные без распределения',
                              key: const ValueKey('report_unassigned'),
                            ),
                          ),
                          ButtonSegment(
                            value: _ReportKind.occupancy,
                            tooltip: small ? 'Заполненность мест' : null,
                            label: Text(
                              small ? 'Места' : 'Заполненность мест',
                              key: const ValueKey('report_occupancy'),
                            ),
                          ),
                          ButtonSegment(
                            value: _ReportKind.card,
                            enabled: first != null,
                            tooltip: first == null
                                ? 'Сначала добавьте призывника'
                                : small
                                ? 'Карточка призывника'
                                : null,
                            label: Text(small ? 'Карточка' : 'Карточка призывника', key: const ValueKey('report_card')),
                          ),
                        ],
                        onSelectionChanged: (selection) {
                          switch (selection.single) {
                            case _ReportKind.unassigned:
                              showUnassigned();
                            case _ReportKind.occupancy:
                              showOccupancy();
                            case _ReportKind.card:
                              if (first != null) {
                                showCard(_cardConscriptId ?? first.id);
                              }
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
    body: Card(
      clipBehavior: Clip.antiAlias,
      child: PanelTransition(
        child: KeyedSubtree(
          key: ValueKey(_kind),
          child: _ReportBody(
            onSelect: showCard,
            kind: _kind,
            registry: widget.registry,
            cardConscriptId: _cardConscriptId,
          ),
        ),
      ),
    ),
  );
}

/// У стандартного SegmentedButton внутренние углы прямые, в том числе у слоя нажатия.
class _SegmentClipper extends CustomClipper<Path> {
  const _SegmentClipper();

  @override
  Path getClip(Size size) {
    final path = Path();
    final width = size.width / _ReportKind.values.length;
    for (final kind in _ReportKind.values) {
      final rect = Rect.fromLTWH(kind.index * width, 0, width, size.height);
      path.addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(10)));
    }
    return path;
  }

  @override
  bool shouldReclip(_SegmentClipper oldClipper) => false;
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
        return Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 828),
            child: ListView(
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
            ),
          ),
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
