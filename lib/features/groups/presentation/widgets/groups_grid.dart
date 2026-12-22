import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group.dart';
import '../screens/group_details_screen.dart';
import 'group_card.dart';
import 'pending_requests_badge.dart';

class GroupsGrid extends StatelessWidget {
  const GroupsGrid({super.key, required this.groups, required this.isTeacher});

  final List<Group> groups;
  final bool isTeacher;

  void _open(BuildContext context, Group group) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => GroupDetailsScreen(group: group)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) {
      return EmptyState(
        icon: Icons.groups_outlined,
        message: AppLocalizations.of(context).noGroupsTeacher,
      );
    }

    return ContentWidth(
      maxWidth: 1100,
      child: GridView.builder(
        padding: EdgeInsetsDirectional.all(context.isCompact ? 16 : 32),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 360,
          mainAxisExtent: 96,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          final group = groups[index];
          return GroupCard(
            group: group,
            onTap: isTeacher ? () => _open(context, group) : null,
            trailing:
                isTeacher ? PendingRequestsBadge(groupId: group.id) : null,
          );
        },
      ),
    );
  }
}
