enum ConscriptStatus { onRecord, examined, assigned }

extension ConscriptStatusDisplay on ConscriptStatus {
  String get label {
    switch (this) {
      case ConscriptStatus.onRecord:
        return 'На учёте';
      case ConscriptStatus.examined:
        return 'Осмотрен';
      case ConscriptStatus.assigned:
        return 'Распределён';
    }
  }
}
