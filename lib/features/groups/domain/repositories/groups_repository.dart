import '../entities/group.dart';
import '../entities/group_member.dart';

abstract interface class GroupsRepository {
  Stream<List<Group>> watchAllGroups();

  Stream<List<Group>> watchTeacherGroups(String teacherId);

  Stream<List<Group>> watchStudentGroups(String studentId);

  Stream<List<GroupMember>> watchMembers(String groupId);

  Stream<int> watchPendingCount(String groupId);

  Future<void> createGroup({required String teacherId, required String name});

  Future<void> requestToJoin({
    required Group group,
    required String uid,
    required String displayName,
    required String phone,
    required String email,
  });

  Future<void> setMemberStatus({
    required String groupId,
    required String uid,
    required MembershipStatus status,
  });

  Future<void> rejectRequest({required String groupId, required String uid});
}
