enum StaffRole { commissar, sectionChief, inspector, clerk }

extension StaffRoleDisplay on StaffRole {
  String get label => switch (this) {
    StaffRole.commissar => 'Военком',
    StaffRole.sectionChief => 'Начальник отдела',
    StaffRole.inspector => 'Инспектор',
    StaffRole.clerk => 'Делопроизводитель',
  };
}
