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

  Future<void> updateCard() async {
    await showOperationResultDialog(
      context,
      widget.registry.updateCard(name: _nameCtrl.text, address: _addressCtrl.text, phone: _phoneCtrl.text),
    );
  }

  void openEmployees() => setState(() => _section = _MainSection.employees);
  void openDoctors() => setState(() => _section = _MainSection.doctors);
  void openConscripts() => setState(() => _section = _MainSection.conscripts);
  void openUnits() => setState(() => _section = _MainSection.units);
  void openReports() => setState(() => _section = _MainSection.reports);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    final compact = size.width < 760 || size.height < 620;
    return Scaffold(
      key: const ValueKey('main_window'),
      appBar: AppBar(title: const Text('Военкомат')),
      body: Row(
        children: [
          NavigationRail(
            key: const ValueKey('main_nav'),
            selectedIndex: _section.index,
            onDestinationSelected: (i) => setState(() => _section = _MainSection.values[i]),
            scrollable: true,
            minWidth: compact ? 64 : null,
            labelType: compact ? NavigationRailLabelType.none : NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Icon(Icons.account_balance, color: scheme.primary, size: 28),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined, key: ValueKey('nav_card')),
                selectedIcon: Icon(Icons.home),
                label: Text('Карточка'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people_outline, key: ValueKey('nav_employees')),
                selectedIcon: Icon(Icons.people),
                label: Text('Сотрудники'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.medical_services_outlined, key: ValueKey('nav_doctors')),
                selectedIcon: Icon(Icons.medical_services),
                label: Text('Врачи'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline, key: ValueKey('nav_conscripts')),
                selectedIcon: Icon(Icons.person),
                label: Text('Призывники'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.shield_outlined, key: ValueKey('nav_units')),
                selectedIcon: Icon(Icons.shield),
                label: Text('Части'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assessment_outlined, key: ValueKey('nav_reports')),
                selectedIcon: Icon(Icons.assessment),
                label: Text('Отчёты'),
              ),
            ],
          ),
          VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            child: Padding(
              padding: compact ? const EdgeInsets.all(12) : pagePadding,
              child: _MainSectionBody(section: _section, registry: widget.registry, mainWindow: this),
            ),
          ),
        ],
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
                      Text('Карточка военкомата', style: theme.textTheme.headlineSmall),
                      Text(
                        'Название, адрес и телефон комиссариата',
                        style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                  TextField(
                    key: const ValueKey('card_name'),
                    controller: mainWindow._nameCtrl,
                    decoration: const InputDecoration(labelText: 'Название'),
                  ),
                  TextField(
                    key: const ValueKey('card_address'),
                    controller: mainWindow._addressCtrl,
                    decoration: const InputDecoration(labelText: 'Адрес'),
                  ),
                  TextField(
                    key: const ValueKey('card_phone'),
                    controller: mainWindow._phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Телефон'),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      key: const ValueKey('card_save'),
                      onPressed: mainWindow.updateCard,
                      child: const Text('Сохранить'),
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
