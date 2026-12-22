import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/group.dart';
import '../../domain/entities/group_member.dart';
import '../../domain/failures/group_failure.dart';
import '../../domain/repositories/groups_repository.dart';
import '../mappers/group_mapper.dart';
import '../mappers/member_mapper.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  GroupsRepositoryImpl(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _groups =>
      _firestore.collection('groups');

  CollectionReference<Map<String, dynamic>> _members(String groupId) =>
      _groups.doc(groupId).collection('members');

  @override
  Stream<List<Group>> watchAllGroups() {
    return _groups
        .orderBy('createdAt')
        .snapshots()
        .map((snapshot) => snapshot.docs.map(GroupMapper.fromGroupDoc).toList());
  }

  @override
  Stream<List<Group>> watchTeacherGroups(String teacherId) {
    return _groups
        .where('teacherId', isEqualTo: teacherId)
        .snapshots()
        .map(
          (snapshot) => GroupMapper.newestFirst(snapshot, 'createdAt')
              .map(GroupMapper.fromGroupDoc)
              .toList(),
        );
  }

  @override
  Stream<List<Group>> watchStudentGroups(String studentId) {
    return _firestore
        .collectionGroup('members')
        .where('uid', isEqualTo: studentId)
        .snapshots()
        .map(
          (snapshot) => GroupMapper.newestFirst(snapshot, 'joinedAt')
              .map(GroupMapper.fromMemberDoc)
              .toList(),
        );
  }

  @override
  Stream<List<GroupMember>> watchMembers(String groupId) {
    return _members(groupId)
        .orderBy('joinedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(MemberMapper.fromDoc).toList());
  }

  @override
  Stream<int> watchPendingCount(String groupId) {
    return _members(groupId)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snapshot) => snapshot.size);
  }

  @override
  Future<void> createGroup({required String teacherId, required String name}) {
    return _guard(() async {
      await _groups.add(
        GroupMapper.newGroup(teacherId: teacherId, name: name.trim()),
      );
    });
  }

  @override
  Future<void> requestToJoin({
    required Group group,
    required String uid,
    required String displayName,
    required String phone,
    required String email,
  }) {
    return _guard(
      () => _members(group.id).doc(uid).set(
            MemberMapper.newRequest(
              uid: uid,
              groupId: group.id,
              groupName: group.name,
              displayName: displayName,
              phone: phone,
              email: email,
            ),
          ),
    );
  }

  @override
  Future<void> setMemberStatus({
    required String groupId,
    required String uid,
    required MembershipStatus status,
  }) {
    return _guard(
      () => _members(groupId).doc(uid).update({'status': status.name}),
    );
  }

  @override
  Future<void> rejectRequest({required String groupId, required String uid}) {
    return _guard(() => _members(groupId).doc(uid).delete());
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on FirebaseException catch (e) {
      final network = e.code == 'unavailable';
      throw GroupFailure(
        network ? GroupFailureCode.network : GroupFailureCode.unknown,
      );
    }
  }
}
