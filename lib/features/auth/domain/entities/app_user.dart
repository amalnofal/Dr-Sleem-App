import 'user_role.dart';

class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
    required this.isPaid,
    this.paidUntil,
  });

  final String uid;
  final String email;
  final String displayName;
  final UserRole role;
  final bool isPaid;
  final DateTime? paidUntil;

  bool get isTeacher => role == UserRole.teacher;
}
