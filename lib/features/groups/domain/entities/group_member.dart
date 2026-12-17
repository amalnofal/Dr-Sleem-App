class GroupMember {
  const GroupMember({
    required this.uid,
    required this.displayName,
    required this.joinedAt,
  });

  final String uid;
  final String displayName;
  final DateTime joinedAt;
}
