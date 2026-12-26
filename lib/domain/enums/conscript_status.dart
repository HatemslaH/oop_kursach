enum ConscriptStatus { onRecord, examined, assigned }

extension ConscriptStatusDisplay on ConscriptStatus {
  String get label => switch (this) {
    ConscriptStatus.onRecord => 'На учёте',
    ConscriptStatus.examined => 'Осмотрен',
    ConscriptStatus.assigned => 'Распределён',
  };
}
