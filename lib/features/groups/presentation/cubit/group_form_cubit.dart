import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/group.dart';
import '../../domain/failures/group_failure.dart';
import '../../domain/repositories/groups_repository.dart';
import 'group_form_state.dart';

class GroupFormCubit extends Cubit<GroupFormState> {
  GroupFormCubit(this._repository) : super(const GroupFormState());

  final GroupsRepository _repository;

  Future<void> createGroup({required String teacherId, required String name}) {
    return _run(() => _repository.createGroup(teacherId: teacherId, name: name));
  }

  Future<void> requestToJoin({
    required Group group,
    required String uid,
    required String displayName,
    required String phone,
    required String email,
  }) {
    return _run(
      () => _repository.requestToJoin(
        group: group,
        uid: uid,
        displayName: displayName,
        phone: phone,
        email: email,
      ),
    );
  }

  Future<void> _run(Future<void> Function() action) async {
    _emit(const GroupFormState(status: GroupFormStatus.submitting));

    try {
      await action();
      _emit(const GroupFormState(status: GroupFormStatus.success));
    } on GroupFailure catch (failure) {
      _emit(GroupFormState(status: GroupFormStatus.failure, error: failure.code));
    } catch (_) {
      _emit(const GroupFormState(
        status: GroupFormStatus.failure,
        error: GroupFailureCode.unknown,
      ));
    }
  }

  void _emit(GroupFormState state) {
    if (!isClosed) emit(state);
  }
}
