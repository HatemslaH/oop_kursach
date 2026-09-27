enum StaffRole { commissar, sectionChief, inspector, clerk }

extension StaffRoleDisplay on StaffRole {
  String get label {
    switch (this) {
      case StaffRole.commissar:
        return 'Военком';
      case StaffRole.sectionChief:
        return 'Начальник отдела';
      case StaffRole.inspector:
        return 'Инспектор';
      case StaffRole.clerk:
        return 'Делопроизводитель';
    }
  }
}
