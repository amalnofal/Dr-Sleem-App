enum UserRole { student, teacher }

class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.phone,
    required this.role,
    required this.isPaid,
    this.paidUntil,
  });

  final String uid;
  final String email;
  final String displayName;
  final String phone;
  final UserRole role;
  final bool isPaid;
  final DateTime? paidUntil;

  bool get isTeacher => role == UserRole.teacher;
}
