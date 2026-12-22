import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/group_member.dart';
import '../../domain/failures/group_failure.dart';
import '../../domain/repositories/groups_repository.dart';

class MemberActionsCubit extends Cubit<GroupFailureCode?> {
  MemberActionsCubit(this._repository, this._groupId) : super(null);

  final GroupsRepository _repository;
  final String _groupId;

  Future<void> approve(String uid) => _setStatus(uid, MembershipStatus.active);

  Future<void> suspend(String uid) => _setStatus(uid, MembershipStatus.removed);

  Future<void> restore(String uid) => _setStatus(uid, MembershipStatus.active);

  Future<void> reject(String uid) {
    return _run(() => _repository.rejectRequest(groupId: _groupId, uid: uid));
  }

  Future<void> _setStatus(String uid, MembershipStatus status) {
    return _run(
      () => _repository.setMemberStatus(
        groupId: _groupId,
        uid: uid,
        status: status,
      ),
    );
  }

  Future<void> _run(Future<void> Function() action) async {
    _emit(null);

    try {
      await action();
    } on GroupFailure catch (failure) {
      _emit(failure.code);
    } catch (_) {
      _emit(GroupFailureCode.unknown);
    }
  }

  void _emit(GroupFailureCode? state) {
    if (!isClosed) emit(state);
  }
}
