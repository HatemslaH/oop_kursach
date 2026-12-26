import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/examination.dart';
import 'package:oop_kursach/domain/enums/conscript_status.dart';
import 'package:oop_kursach/domain/enums/doctor_specialty.dart';
import 'package:oop_kursach/domain/enums/fitness_category.dart';

class ConscriptDetails extends StatelessWidget {
  const ConscriptDetails({super.key, required this.person, required this.exams});

  final Conscript person;
  final List<Examination> exams;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final date = DateFormat('dd.MM.yyyy');
    final label = theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant);
    final fields = {
      'Дата рождения': date.format(person.birthDate),
      'Адрес': person.address,
      'Образование': person.education,
      'ВУС': person.specialtyCode,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(color: scheme.secondaryContainer, borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (title, value) in [
                  ('Статус', person.status.label),
                  ('Категория годности', person.fitness?.displayLetter ?? '—'),
                ])
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(title, style: theme.textTheme.labelLarge?.copyWith(color: scheme.onSecondaryContainer)),
                        Text(value, style: theme.textTheme.titleLarge?.copyWith(color: scheme.primary)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (final field in fields.entries)
          if (field.value.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 136, child: Text(field.key, style: label)),
                  Expanded(child: Text(field.value, style: theme.textTheme.bodyLarge)),
                ],
              ),
            ),
        const Divider(height: 36),
        Text('Осмотры', style: theme.textTheme.titleLarge),
        if (exams.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text('Осмотров пока нет', style: label),
          ),
        for (final (index, exam) in exams.indexed) ...[
          if (index > 0) const Divider(height: 32) else const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(date.format(exam.examDate), style: label)),
              Text(
                'Категория ${exam.partialFitness.displayLetter}',
                style: theme.textTheme.titleSmall?.copyWith(color: scheme.primary, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(exam.doctor.fullName(), style: theme.textTheme.titleMedium),
          Text(exam.doctor.specialty.label, style: label),
          const SizedBox(height: 8),
          Text(exam.conclusion, style: theme.textTheme.bodyLarge),
        ],
      ],
    );
  }
}
