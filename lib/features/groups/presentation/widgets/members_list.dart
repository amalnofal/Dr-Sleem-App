import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';
import 'member_tile.dart';

class MembersList extends StatelessWidget {
  const MembersList({super.key, required this.members});

  final List<GroupMember> members;

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      return Padding(
        padding: const EdgeInsetsDirectional.symmetric(vertical: 16),
        child: Text(AppLocalizations.of(context).noMembers),
      );
    }

    return Card(
      child: Column(
        children: [for (final member in members) MemberTile(member: member)],
      ),
    );
  }
}
