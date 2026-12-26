/// Выбор способа подбора места в UI.
enum Criterion { bySpecialty, byOpenSlots, byBranch }

extension CriterionDisplay on Criterion {
  String get label => switch (this) {
    Criterion.bySpecialty => 'По совпадению ВУС',
    Criterion.byOpenSlots => 'По числу свободных мест',
    Criterion.byBranch => 'По роду войск',
  };
}
