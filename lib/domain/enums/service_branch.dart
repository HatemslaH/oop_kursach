enum ServiceBranch { groundForces, aerospaceForces, navy, strategicRocketForces, airborne }

extension ServiceBranchDisplay on ServiceBranch {
  String get label => switch (this) {
    ServiceBranch.groundForces => 'Сухопутные войска',
    ServiceBranch.aerospaceForces => 'ВКС',
    ServiceBranch.navy => 'ВМФ',
    ServiceBranch.strategicRocketForces => 'РВСН',
    ServiceBranch.airborne => 'ВДВ',
  };
}
