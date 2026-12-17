import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/group_member.dart';

abstract final class MemberMapper {
  static GroupMember fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    final joinedAt = data['joinedAt'];

    return GroupMember(
      uid: doc.id,
      displayName: data['displayName'] as String? ?? '',
      joinedAt: joinedAt is Timestamp ? joinedAt.toDate() : DateTime.now(),
    );
  }

  static Map<String, dynamic> newMember({
    required String uid,
    required String groupId,
    required String groupName,
    required String displayName,
    required String joinCode,
  }) {
    return {
      'uid': uid,
      'groupId': groupId,
      'groupName': groupName,
      'displayName': displayName,
      'joinCode': joinCode,
      'joinedAt': FieldValue.serverTimestamp(),
    };
  }
}
