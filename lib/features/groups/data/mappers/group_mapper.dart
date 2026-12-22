import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/group.dart';
import '../../domain/entities/group_member.dart';

abstract final class GroupMapper {
  static Group fromGroupDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Group(id: doc.id, name: data['name'] as String? ?? '');
  }

  static Group fromMemberDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Group(
      id: data['groupId'] as String? ?? '',
      name: data['groupName'] as String? ?? '',
      status: statusFrom(data['status'] as String?),
    );
  }

  static MembershipStatus statusFrom(String? value) {
    return switch (value) {
      'pending' => MembershipStatus.pending,
      'removed' => MembershipStatus.removed,
      _ => MembershipStatus.active,
    };
  }

  static List<QueryDocumentSnapshot<Map<String, dynamic>>> newestFirst(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String dateField,
  ) {
    final docs = [...snapshot.docs];
    docs.sort((a, b) => _dateOf(b, dateField).compareTo(_dateOf(a, dateField)));
    return docs;
  }

  static DateTime _dateOf(
    DocumentSnapshot<Map<String, dynamic>> doc,
    String field,
  ) {
    final value = doc.data()?[field];
    return value is Timestamp ? value.toDate() : DateTime.now();
  }

  static Map<String, dynamic> newGroup({
    required String teacherId,
    required String name,
  }) {
    return {
      'name': name,
      'teacherId': teacherId,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
