import 'package:material_ui/material_ui.dart';

import '../../domain/entities/group_member.dart';

class MemberTile extends StatelessWidget {
  const MemberTile({
    super.key,
    required this.member,
    this.subtitle,
    this.trailing,
  });

  final GroupMember member;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final name = member.displayName.isNotEmpty
        ? member.displayName
        : (member.email.isNotEmpty ? member.email : member.uid);
    final subtitle = this.subtitle;

    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 8),
      minVerticalPadding: 12,
      horizontalTitleGap: 16,
      leading: CircleAvatar(child: Text(name.substring(0, 1).toUpperCase())),
      title: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: subtitle == null ? null : Text(subtitle),
      trailing: trailing,
    );
  }
}
