import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';
import '../cubit/member_actions_cubit.dart';
import 'member_tile.dart';

class PendingMemberTile extends StatelessWidget {
  const PendingMemberTile({super.key, required this.member});

  final GroupMember member;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final actions = context.read<MemberActionsCubit>();

    return MemberTile(
      member: member,
      subtitle: member.phone.isEmpty ? null : member.phone,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(
              Icons.check_circle_outline,
              color: AppColors.indicatorGreen,
            ),
            tooltip: t.approve,
            onPressed: () => actions.approve(member.uid),
          ),
          IconButton(
            icon: Icon(
              Icons.cancel_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            tooltip: t.reject,
            onPressed: () => actions.reject(member.uid),
          ),
        ],
      ),
    );
  }
}
