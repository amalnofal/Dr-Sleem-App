import '../entities/group.dart';
import '../entities/group_member.dart';

abstract interface class GroupsRepository {
  Stream<List<Group>> watchTeacherGroups(String teacherId);

  Stream<List<Group>> watchStudentGroups(String studentId);

  Stream<List<GroupMember>> watchMembers(String groupId);

  Future<void> createGroup({required String teacherId, required String name});

  Future<void> joinGroup({
    required String uid,
    required String displayName,
    required String code,
  });
}
