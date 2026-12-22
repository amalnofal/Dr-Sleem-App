import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/app_user.dart';

abstract final class UserMapper {
  static AppUser fromMap(String uid, Map<String, dynamic> data) {
    final paidUntil = data['paidUntil'];

    return AppUser(
      uid: uid,
      email: data['email'] as String? ?? '',
      displayName: data['displayName'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      role: data['role'] == 'teacher' ? UserRole.teacher : UserRole.student,
      isPaid: data['isPaid'] as bool? ?? false,
      paidUntil: paidUntil is Timestamp ? paidUntil.toDate() : null,
    );
  }

  static Map<String, dynamic> newStudent({
    required String email,
    required String displayName,
    String phone = '',
  }) {
    return {
      'displayName': displayName,
      'email': email,
      'phone': phone,
      'role': 'student',
      'isPaid': false,
      'paidUntil': null,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
