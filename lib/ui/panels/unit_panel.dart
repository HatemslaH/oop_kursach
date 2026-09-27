import 'package:flutter/material.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/domain/entities/military_unit.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';

class UnitPanel extends StatefulWidget {
  const UnitPanel({super.key, required this.registry});

  final CommissariatRegistry registry;

  @override
  State<UnitPanel> createState() => UnitPanelState();
}

class UnitPanelState extends State<UnitPanel> {
  int? selectedUnitId;
  int? selectedPostId;

  void show() => setState(() {});

  void showPosts() => setState(() {});

  List<MilitaryUnit> _units() => widget.registry.listUnits();

  Future<void> add() async {
    final data = await _unitForm();
    if (data == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.addUnit(number: data.number, name: data.name, branch: data.branch, locality: data.locality),
    );
    setState(() {});
  }

  Future<void> edit() async {
    final unit = _units().where((u) => u.id == selectedUnitId).firstOrNull;
    if (unit == null) {
      return;
    }
    final data = await _unitForm(number: unit.number, name: unit.name, branch: unit.branch, locality: unit.locality);
    if (data == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.updateUnit(
        id: unit.id,
        number: data.number,
        name: data.name,
        branch: data.branch,
        locality: data.locality,
      ),
    );
    setState(() {});
  }

  Future<void> remove() async {
    if (selectedUnitId == null) {
      return;
    }
    await showOperationResultDialog(context, widget.registry.removeUnit(selectedUnitId!));
    setState(() {
      selectedUnitId = null;
      selectedPostId = null;
    });
  }

  Future<void> addPost() async {
    if (selectedUnitId == null) {
      return;
    }
    final data = await _postForm();
    if (data == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.addPost(
        unitId: selectedUnitId!,
        postTitle: data.title,
        specialtyCode: data.vus,
        acceptsMinorLimits: data.acceptsB,
        slotCount: data.slots,
      ),
    );
    showPosts();
  }

  Future<void> updatePost() async {
    if (selectedPostId == null) {
      return;
    }
    final post = widget.registry.allPosts().where((p) => p.id == selectedPostId).firstOrNull;
    if (post == null) {
      return;
    }
    final data = await _postForm(
      title: post.postTitle,
      vus: post.specialtyCode,
      acceptsB: post.acceptsMinorLimits,
      slots: post.slotCount,
    );
    if (data == null || !mounted) {
      return;
    }
    await showOperationResultDialog(
      context,
      widget.registry.updatePost(
        id: post.id,
        postTitle: data.title,
        specialtyCode: data.vus,
        acceptsMinorLimits: data.acceptsB,
        slotCount: data.slots,
      ),
    );
    showPosts();
  }

  Future<void> removePost() async {
    if (selectedPostId == null) {
      return;
    }
    await showOperationResultDialog(context, widget.registry.removePost(selectedPostId!));
    setState(() => selectedPostId = null);
  }

  void close() {}

  Future<({String number, String name, ServiceBranch branch, String locality})?> _unitForm({
    String number = '',
    String name = '',
    ServiceBranch branch = ServiceBranch.groundForces,
    String locality = '',
  }) async {
    final numberCtrl = TextEditingController(text: number);
    final nameCtrl = TextEditingController(text: name);
    final localityCtrl = TextEditingController(text: locality);
    var selectedBranch = branch;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Воинская часть'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              key: const ValueKey('unit_number'),
              controller: numberCtrl,
              decoration: const InputDecoration(labelText: 'Номер'),
            ),
            TextField(
              key: const ValueKey('unit_name'),
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Название'),
            ),
            DropdownButton<ServiceBranch>(
              value: selectedBranch,
              isExpanded: true,
              items: ServiceBranch.values.map((b) => DropdownMenuItem(value: b, child: Text(b.label))).toList(),
              onChanged: (v) => selectedBranch = v ?? selectedBranch,
            ),
            TextField(
              controller: localityCtrl,
              decoration: const InputDecoration(labelText: 'Населённый пункт'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('OK')),
        ],
      ),
    );
    if (ok == true) {
      return (number: numberCtrl.text, name: nameCtrl.text, branch: selectedBranch, locality: localityCtrl.text);
    }
    return null;
  }

  Future<({String title, String vus, bool acceptsB, int slots})?> _postForm({
    String title = '',
    String vus = '',
    bool acceptsB = false,
    int slots = 1,
  }) async {
    final titleCtrl = TextEditingController(text: title);
    final vusCtrl = TextEditingController(text: vus);
    final slotsCtrl = TextEditingController(text: '$slots');
    var acceptsBLocal = acceptsB;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Место службы'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              key: const ValueKey('post_title'),
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Должность'),
            ),
            TextField(
              key: const ValueKey('post_vus'),
              controller: vusCtrl,
              decoration: const InputDecoration(labelText: 'ВУС'),
            ),
            CheckboxListTile(
              value: acceptsBLocal,
              onChanged: (v) => acceptsBLocal = v ?? false,
              title: const Text('Допуск категории Б'),
            ),
            TextField(
              key: const ValueKey('post_slots'),
              controller: slotsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Число мест'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('OK')),
        ],
      ),
    );
    if (ok == true) {
      return (
        title: titleCtrl.text,
        vus: vusCtrl.text,
        acceptsB: acceptsBLocal,
        slots: int.tryParse(slotsCtrl.text) ?? 1,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final units = _units();
    final posts = selectedUnitId == null ? <ServicePost>[] : widget.registry.postsOf(selectedUnitId!);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Воинские части', style: Theme.of(context).textTheme.titleLarge),
              Wrap(
                spacing: 8,
                children: [
                  FilledButton(key: const ValueKey('units_add'), onPressed: add, child: const Text('Добавить')),
                  FilledButton.tonal(
                    key: const ValueKey('units_edit'),
                    onPressed: selectedUnitId == null ? null : edit,
                    child: const Text('Изменить'),
                  ),
                  FilledButton.tonal(
                    key: const ValueKey('units_remove'),
                    onPressed: selectedUnitId == null ? null : remove,
                    child: const Text('Удалить'),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  key: const ValueKey('units_list'),
                  itemCount: units.length,
                  itemBuilder: (context, index) {
                    final u = units[index];
                    final selected = selectedUnitId == u.id;
                    return ListTile(
                      key: ValueKey('unit_${u.id}'),
                      selected: selected,
                      selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
                      title: Text('${u.number} — ${u.name}'),
                      subtitle: Text(u.branch.label),
                      onTap: () => setState(() {
                        selectedUnitId = u.id;
                        selectedPostId = null;
                      }),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Места службы', style: Theme.of(context).textTheme.titleLarge),
              Wrap(
                spacing: 8,
                children: [
                  FilledButton(
                    key: const ValueKey('posts_add'),
                    onPressed: selectedUnitId == null ? null : addPost,
                    child: const Text('Добавить место'),
                  ),
                  FilledButton.tonal(
                    key: const ValueKey('posts_edit'),
                    onPressed: selectedPostId == null ? null : updatePost,
                    child: const Text('Изменить'),
                  ),
                  FilledButton.tonal(
                    key: const ValueKey('posts_remove'),
                    onPressed: selectedPostId == null ? null : removePost,
                    child: const Text('Удалить'),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  key: const ValueKey('posts_list'),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final p = posts[index];
                    final selected = selectedPostId == p.id;
                    return ListTile(
                      key: ValueKey('post_${p.id}'),
                      selected: selected,
                      selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
                      title: Text(p.postTitle),
                      subtitle: Text('ВУС ${p.specialtyCode}, свободно ${p.openSlots()}/${p.slotCount}'),
                      onTap: () => setState(() => selectedPostId = p.id),
                    );
                  },
                ),
              ),
            ],
          ),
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
