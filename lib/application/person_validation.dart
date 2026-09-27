String? validatePersonNames({required String lastName, required String firstName, required DateTime birthDate}) {
  if (lastName.trim().isEmpty || firstName.trim().isEmpty) {
    return 'Фамилия и имя обязательны.';
  }
  final today = DateTime.now();
  final birth = DateTime(birthDate.year, birthDate.month, birthDate.day);
  final now = DateTime(today.year, today.month, today.day);
  if (!birth.isBefore(now)) {
    return 'Дата рождения должна быть раньше текущей даты.';
  }
  return null;
}
