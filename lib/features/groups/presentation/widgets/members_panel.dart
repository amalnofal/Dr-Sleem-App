import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';
import 'active_member_tile.dart';
import 'members_section.dart';
import 'pending_member_tile.dart';
import 'removed_member_tile.dart';

class MembersPanel extends StatelessWidget {
  const MembersPanel({super.key, required this.members});

  final List<GroupMember> members;

  List<GroupMember> _with(MembershipStatus status) =>
      members.where((member) => member.status == status).toList();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final requests = MembersSection(
      title: t.joinRequests,
      emptyText: t.noRequests,
      tiles: [
        for (final member in _with(MembershipStatus.pending))
          PendingMemberTile(member: member),
      ],
    );
    final students = MembersSection(
      title: t.members,
      emptyText: t.noMembers,
      tiles: [
        for (final member in _with(MembershipStatus.active))
          ActiveMemberTile(member: member),
      ],
    );
    final removed = _with(MembershipStatus.removed);
    final suspended = removed.isEmpty
        ? null
        : MembersSection(
            title: t.suspendedMembers,
            tiles: [for (final member in removed) RemovedMemberTile(member: member)],
          );

    if (context.screenSize == ScreenSize.expanded) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 24,
        children: [
          Expanded(
            flex: 4,
            child: Column(spacing: 24, children: [requests, ?suspended]),
          ),
          Expanded(flex: 6, child: students),
        ],
      );
    }

    return Column(spacing: 24, children: [requests, students, ?suspended]);
  }
}
