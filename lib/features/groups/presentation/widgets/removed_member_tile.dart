import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';
import '../cubit/member_actions_cubit.dart';
import 'member_tile.dart';

class RemovedMemberTile extends StatelessWidget {
  const RemovedMemberTile({super.key, required this.member});

  final GroupMember member;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return MemberTile(
      member: member,
      trailing: TextButton(
        onPressed: () => context.read<MemberActionsCubit>().restore(member.uid),
        child: Text(t.restore),
      ),
    );
  }
}
