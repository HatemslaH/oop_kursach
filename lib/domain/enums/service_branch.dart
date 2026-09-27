enum ServiceBranch { groundForces, aerospaceForces, navy, strategicRocketForces, airborne }

extension ServiceBranchDisplay on ServiceBranch {
  String get label {
    switch (this) {
      case ServiceBranch.groundForces:
        return 'Сухопутные войска';
      case ServiceBranch.aerospaceForces:
        return 'ВКС';
      case ServiceBranch.navy:
        return 'ВМФ';
      case ServiceBranch.strategicRocketForces:
        return 'РВСН';
      case ServiceBranch.airborne:
        return 'ВДВ';
    }
  }
}
