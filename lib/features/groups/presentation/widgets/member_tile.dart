import 'package:material_ui/material_ui.dart';

import '../../domain/entities/group_member.dart';

class MemberTile extends StatelessWidget {
  const MemberTile({super.key, required this.member});

  final GroupMember member;

  @override
  Widget build(BuildContext context) {
    final name = member.displayName.isEmpty ? member.uid : member.displayName;
    final joined = MaterialLocalizations.of(context).formatShortDate(
      member.joinedAt,
    );

    return ListTile(
      leading: CircleAvatar(child: Text(name.substring(0, 1).toUpperCase())),
      title: Text(name),
      subtitle: Text(joined),
    );
  }
}
