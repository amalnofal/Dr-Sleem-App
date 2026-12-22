import 'group_member.dart';

class Group {
  const Group({required this.id, required this.name, this.status});

  final String id;
  final String name;
  final MembershipStatus? status;
}
