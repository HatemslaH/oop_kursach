/// Выбор способа подбора места в UI.
enum Criterion { bySpecialty, byOpenSlots, byBranch }

extension CriterionDisplay on Criterion {
  String get label {
    switch (this) {
      case Criterion.bySpecialty:
        return 'По совпадению ВУС';
      case Criterion.byOpenSlots:
        return 'По числу свободных мест';
      case Criterion.byBranch:
        return 'По роду войск';
    }
  }
}
