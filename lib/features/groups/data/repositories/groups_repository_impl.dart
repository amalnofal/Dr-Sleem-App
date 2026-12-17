import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/group.dart';
import '../../domain/entities/group_member.dart';
import '../../domain/failures/group_failure.dart';
import '../../domain/policies/join_code.dart';
import '../../domain/repositories/groups_repository.dart';
import '../mappers/group_mapper.dart';
import '../mappers/member_mapper.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  GroupsRepositoryImpl(this._firestore);

  static const _maxCodeAttempts = 5;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _groups =>
      _firestore.collection('groups');

  CollectionReference<Map<String, dynamic>> get _joinCodes =>
      _firestore.collection('joinCodes');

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
    return _groups
        .doc(groupId)
        .collection('members')
        .orderBy('joinedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(MemberMapper.fromDoc).toList());
  }

  @override
  Future<void> createGroup({required String teacherId, required String name}) {
    return _guard(() async {
      for (var attempt = 0; attempt < _maxCodeAttempts; attempt++) {
        final created = await _tryCreate(
          teacherId: teacherId,
          name: name.trim(),
          code: JoinCode.generate(),
        );
        if (created) return;
      }
      throw const GroupFailure(GroupFailureCode.unknown);
    });
  }

  @override
  Future<void> joinGroup({
    required String uid,
    required String displayName,
    required String code,
  }) {
    return _guard(() async {
      final cleanCode = JoinCode.normalize(code);
      if (cleanCode == null) {
        throw const GroupFailure(GroupFailureCode.invalidCode);
      }

      final codeData = (await _joinCodes.doc(cleanCode).get()).data();
      if (codeData == null) {
        throw const GroupFailure(GroupFailureCode.invalidCode);
      }

      final groupId = codeData['groupId'] as String;
      await _groups.doc(groupId).collection('members').doc(uid).set(
            MemberMapper.newMember(
              uid: uid,
              groupId: groupId,
              groupName: codeData['groupName'] as String,
              displayName: displayName,
              joinCode: cleanCode,
            ),
          );
    });
  }

  Future<bool> _tryCreate({
    required String teacherId,
    required String name,
    required String code,
  }) {
    final groupRef = _groups.doc();
    final codeRef = _joinCodes.doc(code);

    return _firestore.runTransaction((transaction) async {
      if ((await transaction.get(codeRef)).exists) return false;

      transaction.set(
        groupRef,
        GroupMapper.newGroup(teacherId: teacherId, name: name, joinCode: code),
      );
      transaction.set(codeRef, {'groupId': groupRef.id, 'groupName': name});
      return true;
    });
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
