import '../../domain/failures/group_failure.dart';

enum GroupFormStatus { idle, submitting, success, failure }

class GroupFormState {
  const GroupFormState({this.status = GroupFormStatus.idle, this.error});

  final GroupFormStatus status;
  final GroupFailureCode? error;
}
