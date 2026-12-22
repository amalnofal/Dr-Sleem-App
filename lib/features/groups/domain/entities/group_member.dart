enum MembershipStatus { pending, active, removed }

class GroupMember {
  const GroupMember({
    required this.uid,
    required this.displayName,
    required this.phone,
    required this.email,
    required this.status,
    required this.joinedAt,
  });

  final String uid;
  final String displayName;
  final String phone;
  final String email;
  final MembershipStatus status;
  final DateTime joinedAt;
}
