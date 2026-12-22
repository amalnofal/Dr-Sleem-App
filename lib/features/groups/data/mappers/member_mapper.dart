import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/group_member.dart';
import 'group_mapper.dart';

abstract final class MemberMapper {
  static GroupMember fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    final joinedAt = data['joinedAt'];

    return GroupMember(
      uid: doc.id,
      displayName: data['displayName'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      email: data['email'] as String? ?? '',
      status: GroupMapper.statusFrom(data['status'] as String?),
      joinedAt: joinedAt is Timestamp ? joinedAt.toDate() : DateTime.now(),
    );
  }

  static Map<String, dynamic> newRequest({
    required String uid,
    required String groupId,
    required String groupName,
    required String displayName,
    required String phone,
    required String email,
  }) {
    return {
      'uid': uid,
      'groupId': groupId,
      'groupName': groupName,
      'displayName': displayName,
      'phone': phone,
      'email': email,
      'status': 'pending',
      'joinedAt': FieldValue.serverTimestamp(),
    };
  }
}
