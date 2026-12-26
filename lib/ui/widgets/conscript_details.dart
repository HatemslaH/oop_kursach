import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

class ConscriptDetails extends StatelessWidget {
  const ConscriptDetails({super.key, required this.person, required this.exams});

  final Conscript person;
  final List<Examination> exams;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final date = DateFormat('dd.MM.yyyy');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Wrap(
          spacing: 24,
          runSpacing: 6,
          children: [
            Text('Статус: ${person.status.label}', style: theme.textTheme.titleMedium),
            Text('Категория: ${person.fitness?.displayLetter ?? '—'}', style: theme.textTheme.titleMedium),
          ],
        ),
        Text('Дата рождения: ${date.format(person.birthDate)}'),
        if (person.address.isNotEmpty) Text('Адрес: ${person.address}'),
        if (person.education.isNotEmpty) Text('Образование: ${person.education}'),
        if (person.specialtyCode.isNotEmpty) Text('ВУС: ${person.specialtyCode}'),
        const Divider(height: 24),
        Text('Осмотры', style: theme.textTheme.titleMedium),
        if (exams.isEmpty) const Text('Осмотров пока нет'),
        for (final exam in exams) ...[
          Text(
            '${date.format(exam.examDate)} · ${exam.doctor.fullName()} · ${exam.partialFitness.displayLetter}',
            style: theme.textTheme.titleSmall,
          ),
          Text(exam.conclusion),
        ],
      ],
    );
  }
}
