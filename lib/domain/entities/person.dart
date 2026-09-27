/// Общая часть карточки человека.
abstract class Person {
  Person({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.middleName,
    required this.birthDate,
  });

  int id;
  String lastName;
  String firstName;
  String middleName;
  DateTime birthDate;

  String fullName() {
    final parts = <String>[lastName, firstName];
    if (middleName.isNotEmpty) {
      parts.add(middleName);
    }
    return parts.join(' ');
  }
}
