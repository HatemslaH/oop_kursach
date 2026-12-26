import 'dart:io';
import 'dart:math' show pi;

import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/ui/app_theme.dart';
import 'package:oop_kursach/ui/appearance_settings.dart';
import 'package:oop_kursach/ui/panels/conscript_panel.dart';
import 'package:oop_kursach/ui/panels/doctor_panel.dart';
import 'package:oop_kursach/ui/panels/employee_panel.dart';
import 'package:oop_kursach/ui/panels/report_panel.dart';
import 'package:oop_kursach/ui/panels/unit_panel.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

enum _MainSection {
  card(Icons.home_outlined, 'Карточка'),
  employees(Icons.people_outline, 'Сотрудники'),
  doctors(Icons.medical_services_outlined, 'Врачи'),
  conscripts(Icons.person_outline, 'Призывники'),
  units(Icons.shield_outlined, 'Части'),
  reports(Icons.assessment_outlined, 'Отчёты');

  const _MainSection(this.icon, this.label);
  final IconData icon;
  final String label;
}

/// Главное окно приложения.
class MainWindow extends StatefulWidget {
  const MainWindow({super.key, required this.registry, this.appearanceStore});
  final AppearanceStore? appearanceStore;

  final CommissariatRegistry registry;

  @override
  State<MainWindow> createState() => MainWindowState();
}

class MainWindowState extends State<MainWindow> {
  _MainSection _section = _MainSection.card;
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final settings = widget.appearanceStore?.load() ?? const AppearanceSettings();
    _dark = settings.dark;
    _collapsed = settings.collapsed;
    _overlayOpen = settings.overlayOpen;
    _loadCard();
  }

  void show() => setState(() {});

  void _loadCard() {
    final card = widget.registry.getCard();
    _nameCtrl.text = card.name;
    _addressCtrl.text = card.address;
    _phoneCtrl.text = card.phone;
  }

  bool get _dirty {
    final card = widget.registry.getCard();
    return _nameCtrl.text != card.name || _addressCtrl.text != card.address || _phoneCtrl.text != card.phone;
  }

  Future<void> updateCard() async {
    await showOperationFeedback(
      context,
      widget.registry.updateCard(name: _nameCtrl.text, address: _addressCtrl.text, phone: _phoneCtrl.text),
    );
    if (mounted) {
      setState(() {});
    }
  }

  void openEmployees() => setState(() => _section = _MainSection.employees);
  void openDoctors() => setState(() => _section = _MainSection.doctors);
  void openConscripts() => setState(() => _section = _MainSection.conscripts);
  void openUnits() => setState(() => _section = _MainSection.units);
  void openReports() => setState(() => _section = _MainSection.reports);

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _saveAppearance() {
    try {
      widget.appearanceStore?.save(AppearanceSettings(dark: _dark, collapsed: _collapsed, overlayOpen: _overlayOpen));
    } on FileSystemException catch (error) {
      debugPrint('Не удалось сохранить настройки интерфейса: $error');
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Не удалось сохранить настройки интерфейса.')));
    }
  }

  void _closeOverlay() {
    if (_overlayOpen) {
      setState(() => _overlayOpen = false);
      _saveAppearance();
    }
  }

  bool _dark = false;
  bool _collapsed = false;
  bool _overlayOpen = false;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 980;
    final collapsed = narrow ? !_overlayOpen : _collapsed;
    final duration = motionDuration(context, 340);
    return AnimatedTheme(
      data: _dark ? commissariatDarkTheme : commissariatTheme,
      duration: motionDuration(context, 320),
      curve: Curves.easeInOutCubic,
      child: Scaffold(
        key: const ValueKey('main_window'),
        body: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedPadding(
              duration: duration,
              curve: Curves.easeInOutCubic,
              padding: EdgeInsets.only(left: narrow || collapsed ? 69 : 217),
              child: Padding(
                padding: narrow ? const EdgeInsets.all(12) : pagePadding,
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(_section),
                  tween: Tween(begin: 0.0, end: 1),
                  duration: motionDuration(context, 200),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) => Opacity(
                    opacity: 0.65 + 0.35 * value,
                    child: Transform.translate(offset: Offset(0, 8 * (1 - value)), child: child),
                  ),
                  child: _MainSectionBody(section: _section, registry: widget.registry, mainWindow: this),
                ),
              ),
            ),
            ExcludeSemantics(
              excluding: !(narrow && _overlayOpen),
              child: IgnorePointer(
                ignoring: !(narrow && _overlayOpen),
                child: AnimatedOpacity(
                  duration: duration,
                  opacity: narrow && _overlayOpen ? 1 : 0,
                  child: ModalBarrier(
                    color: Colors.black38,
                    dismissible: true,
                    semanticsLabel: 'Закрыть меню',
                    onDismiss: _closeOverlay,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: duration,
                curve: Curves.easeInOutCubic,
                width: collapsed ? 69 : 217,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final progress = ((constraints.maxWidth - 69) / 148).clamp(0.0, 1.0);
                    return _Sidebar(
                      expansion: progress,
                      section: _section,
                      collapsed: collapsed,
                      dark: _dark,
                      onTheme: () {
                        setState(() => _dark = !_dark);
                        _saveAppearance();
                      },
                      onToggle: () {
                        setState(() {
                          if (narrow) {
                            _overlayOpen = !_overlayOpen;
                          } else {
                            _collapsed = !_collapsed;
                          }
                        });
                        _saveAppearance();
                      },
                      onSelect: (section) {
                        setState(() => _section = section);
                        _closeOverlay();
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.section,
    required this.expansion,
    required this.collapsed,
    required this.dark,
    required this.onTheme,
    required this.onToggle,
    required this.onSelect,
  });
  final _MainSection section;
  final double expansion;
  final bool collapsed, dark;
  final VoidCallback onTheme, onToggle;
  final ValueChanged<_MainSection> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = motionDuration(context, 220);
    final short = MediaQuery.sizeOf(context).height < 530;
    return Material(
      color: scheme.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(right: BorderSide(color: scheme.outlineVariant)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 11, 8),
          child: Column(
            children: [
              if (!short) ...[
                Row(
                  children: [
                    SizedBox.square(
                      dimension: 48,
                      child: Icon(Icons.account_balance_rounded, color: scheme.primary, size: 28),
                    ),
                    Expanded(
                      child: Opacity(
                        opacity: expansion,
                        child: const Text(
                          'Военкомат',
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.clip,
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              Expanded(
                child: SingleChildScrollView(
                  key: const ValueKey('main_nav'),
                  child: Stack(
                    children: [
                      AnimatedPositioned(
                        key: const ValueKey('nav_indicator'),
                        top: section.index * 52.0,
                        left: 0,
                        right: 0,
                        height: 48,
                        duration: duration,
                        curve: Curves.easeInOutCubic,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          for (final item in _MainSection.values)
                            _SidebarAction(
                              key: ValueKey('nav_${item.name}'),
                              label: item.label,
                              collapsed: collapsed,
                              expansion: expansion,
                              icon: AnimatedScale(
                                duration: duration,
                                curve: Curves.easeOutBack,
                                scale: item == section ? 1.13 : 1,
                                child: Icon(item.icon),
                              ),
                              selected: item == section,
                              onTap: () => onSelect(item),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 16),
              _SidebarAction(
                key: const ValueKey('toggle_theme'),
                label: dark ? 'Светлая тема' : 'Тёмная тема',
                collapsed: collapsed,
                expansion: expansion,
                onTap: onTheme,
                icon: AnimatedSwitcher(
                  duration: duration,
                  transitionBuilder: (child, animation) => RotationTransition(
                    turns: Tween(begin: -0.25, end: 0.0).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, key: ValueKey(dark)),
                ),
              ),
              _SidebarAction(
                key: const ValueKey('toggle_sidebar'),
                label: 'Свернуть меню',
                compactLabel: 'Развернуть меню',
                collapsed: collapsed,
                expansion: expansion,
                onTap: onToggle,
                icon: Transform.rotate(
                  key: const ValueKey('sidebar_arrow'),
                  angle: (1 - expansion) * pi,
                  child: const Icon(Icons.keyboard_double_arrow_left),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarAction extends StatelessWidget {
  const _SidebarAction({
    super.key,
    required this.icon,
    required this.expansion,
    required this.label,
    required this.collapsed,
    required this.onTap,
    this.selected = false,
    this.compactLabel,
  });
  final double expansion;
  final Widget icon;
  final String label;
  final String? compactLabel;
  final bool collapsed, selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Semantics(
        button: true,
        selected: selected,
        label: collapsed ? compactLabel ?? label : label,
        child: Tooltip(
          message: collapsed ? compactLabel ?? label : '',
          excludeFromSemantics: true,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onTap,
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    SizedBox.square(
                      dimension: 48,
                      child: IconTheme(
                        data: IconThemeData(color: color, size: 22),
                        child: Center(child: icon),
                      ),
                    ),
                    Expanded(
                      child: Opacity(
                        opacity: Curves.easeOut.transform(expansion),
                        child: AnimatedDefaultTextStyle(
                          duration: motionDuration(context, 180),
                          style: TextStyle(
                            color: color,
                            fontSize: 15,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                          child: Text(label, maxLines: 1, softWrap: false, overflow: TextOverflow.fade),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MainSectionBody extends StatelessWidget {
  const _MainSectionBody({required this.section, required this.registry, required this.mainWindow});

  final _MainSection section;
  final CommissariatRegistry registry;
  final MainWindowState mainWindow;

  @override
  Widget build(BuildContext context) {
    switch (section) {
      case _MainSection.card:
        return _CommissariatCardForm(mainWindow: mainWindow);
      case _MainSection.employees:
        return EmployeePanel(key: const ValueKey('employee_panel'), registry: registry);
      case _MainSection.doctors:
        return DoctorPanel(key: const ValueKey('doctor_panel'), registry: registry);
      case _MainSection.conscripts:
        return ConscriptPanel(key: const ValueKey('conscript_panel'), registry: registry);
      case _MainSection.units:
        return UnitPanel(key: const ValueKey('unit_panel'), registry: registry);
      case _MainSection.reports:
        return ReportPanel(key: const ValueKey('report_panel'), registry: registry);
    }
  }
}

class _CommissariatCardForm extends StatelessWidget {
  const _CommissariatCardForm({required this.mainWindow});

  final MainWindowState mainWindow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Icon(Icons.account_balance_outlined, size: 32, color: theme.colorScheme.primary),
                      const SizedBox(height: 6),
                      Text('Карточка военкомата', style: theme.textTheme.headlineSmall),
                      Text(
                        'Контактные данные комиссариата',
                        style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                  TextField(
                    key: const ValueKey('card_name'),
                    controller: mainWindow._nameCtrl,
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.business), labelText: 'Название'),
                  ),
                  TextField(
                    key: const ValueKey('card_address'),
                    controller: mainWindow._addressCtrl,
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.location_on_outlined), labelText: 'Адрес'),
                  ),
                  TextField(
                    key: const ValueKey('card_phone'),
                    controller: mainWindow._phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.phone_outlined), labelText: 'Телефон'),
                  ),
                  ListenableBuilder(
                    listenable: Listenable.merge([
                      mainWindow._nameCtrl,
                      mainWindow._addressCtrl,
                      mainWindow._phoneCtrl,
                    ]),
                    builder: (context, _) => Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 8,
                      children: [
                        if (mainWindow._dirty)
                          TextButton(onPressed: mainWindow._loadCard, child: const Text('Сбросить')),
                        FilledButton(
                          key: const ValueKey('card_save'),
                          onPressed: mainWindow._dirty ? mainWindow.updateCard : null,
                          child: const Text('Сохранить'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
