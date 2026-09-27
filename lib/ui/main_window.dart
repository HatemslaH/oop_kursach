import 'package:flutter/material.dart';
import 'package:oop_kursach/application/commissariat_registry.dart';
import 'package:oop_kursach/ui/panels/conscript_panel.dart';
import 'package:oop_kursach/ui/panels/doctor_panel.dart';
import 'package:oop_kursach/ui/panels/employee_panel.dart';
import 'package:oop_kursach/ui/panels/report_panel.dart';
import 'package:oop_kursach/ui/panels/unit_panel.dart';
import 'package:oop_kursach/ui/widgets/operation_feedback.dart';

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

  void updateCard() {
    showOperationResult(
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
  Widget build(BuildContext context) => Scaffold(
      key: const ValueKey('main_window'),
      appBar: AppBar(title: const Text('Военкомат')),
      body: Row(
        children: [
          NavigationRail(
            key: const ValueKey('main_nav'),
            selectedIndex: _section.index,
            onDestinationSelected: (i) => setState(() => _section = _MainSection.values[i]),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home, key: ValueKey('nav_card')),
                label: Text('Карточка'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people, key: ValueKey('nav_employees')),
                label: Text('Сотрудники'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.medical_services, key: ValueKey('nav_doctors')),
                label: Text('Врачи'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person, key: ValueKey('nav_conscripts')),
                label: Text('Призывники'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.shield, key: ValueKey('nav_units')),
                label: Text('Части'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assessment, key: ValueKey('nav_reports')),
                label: Text('Отчёты'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _MainSectionBody(section: _section, registry: widget.registry, mainWindow: this),
            ),
          ),
        ],
      ),
    );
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
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Карточка военкомата', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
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
          decoration: const InputDecoration(labelText: 'Телефон'),
        ),
        const SizedBox(height: 12),
        FilledButton(
          key: const ValueKey('card_save'),
          onPressed: mainWindow.updateCard,
          child: const Text('Сохранить'),
        ),
      ],
    );
}
