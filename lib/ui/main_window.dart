import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/ui/panels/conscript_panel.dart';
import 'package:oop_kursach/ui/panels/doctor_panel.dart';
import 'package:oop_kursach/ui/panels/employee_panel.dart';
import 'package:oop_kursach/ui/panels/report_panel.dart';
import 'package:oop_kursach/ui/panels/unit_panel.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';
import 'package:oop_kursach/ui/widgets/ui_layout.dart';

enum _MainSection { card, employees, doctors, conscripts, units, reports }

/// Главное окно приложения.
class MainWindow extends StatefulWidget {
  const MainWindow({super.key, required this.registry});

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

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 980;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      key: const ValueKey('main_window'),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: compact ? 68 : 216,
            child: Material(
              color: scheme.surface,
              child: SingleChildScrollView(
                key: const ValueKey('main_nav'),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox.square(
                          dimension: 48,
                          child: Icon(Icons.account_balance_rounded, color: scheme.primary, size: 28),
                        ),
                        if (!compact)
                          const Expanded(
                            child: Text('Военкомат', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    for (final section in _MainSection.values)
                      _Destination(
                        section: section,
                        compact: compact,
                        selected: section == _section,
                        onTap: () => setState(() => _section = section),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: compact ? const EdgeInsets.all(12) : pagePadding,
              child: TweenAnimationBuilder<double>(
                key: ValueKey(_section),
                tween: Tween(begin: MediaQuery.disableAnimationsOf(context) ? 1.0 : 0.0, end: 1),
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Opacity(
                  opacity: 0.65 + 0.35 * value,
                  child: Transform.translate(offset: Offset(0, 6 * (1 - value)), child: child),
                ),
                child: _MainSectionBody(section: _section, registry: widget.registry, mainWindow: this),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Destination extends StatelessWidget {
  const _Destination({required this.section, required this.compact, required this.selected, required this.onTap});
  final _MainSection section;
  final bool compact, selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, label) = switch (section) {
      _MainSection.card => (Icons.home_outlined, 'Карточка'),
      _MainSection.employees => (Icons.people_outline, 'Сотрудники'),
      _MainSection.doctors => (Icons.medical_services_outlined, 'Врачи'),
      _MainSection.conscripts => (Icons.person_outline, 'Призывники'),
      _MainSection.units => (Icons.shield_outlined, 'Части'),
      _MainSection.reports => (Icons.assessment_outlined, 'Отчёты'),
    };
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Semantics(
        selected: selected,
        button: true,
        child: Tooltip(
          message: compact ? label : '',
          child: Material(
            color: selected ? scheme.primaryContainer : scheme.surface,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              key: ValueKey('nav_${section.name}'),
              onTap: onTap,
              borderRadius: BorderRadius.circular(10),
              child: Row(
                children: [
                  SizedBox.square(dimension: 48, child: Icon(icon, color: color, size: 22)),
                  if (!compact)
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: color,
                          fontSize: 15,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        ),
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
