enum GroupFailureCode { invalidCode, network, unknown }

class GroupFailure implements Exception {
  const GroupFailure(this.code);

  final GroupFailureCode code;
}
