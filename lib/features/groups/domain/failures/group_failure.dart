enum GroupFailureCode { network, unknown }

class GroupFailure implements Exception {
  const GroupFailure(this.code);

  final GroupFailureCode code;
}
