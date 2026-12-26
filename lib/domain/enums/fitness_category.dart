/// Категории годности А–Д.
enum FitnessCategory { fit, minorLimits, limited, temporary, unfit }

extension FitnessCategoryStrictness on FitnessCategory {
  /// Чем меньше индекс, тем строже категория: Д, В, Г, Б, А.
  static const List<FitnessCategory> strictnessOrder = [
    FitnessCategory.unfit,
    FitnessCategory.limited,
    FitnessCategory.temporary,
    FitnessCategory.minorLimits,
    FitnessCategory.fit,
  ];

  int get strictnessIndex => strictnessOrder.indexOf(this);

  static FitnessCategory strictestOf(Iterable<FitnessCategory> categories) {
    var result = categories.first;
    for (final c in categories.skip(1)) {
      if (c.strictnessIndex < result.strictnessIndex) {
        result = c;
      }
    }
    return result;
  }

  String get displayLetter => switch (this) {
    FitnessCategory.fit => 'А',
    FitnessCategory.minorLimits => 'Б',
    FitnessCategory.limited => 'В',
    FitnessCategory.temporary => 'Г',
    FitnessCategory.unfit => 'Д',
  };
}
