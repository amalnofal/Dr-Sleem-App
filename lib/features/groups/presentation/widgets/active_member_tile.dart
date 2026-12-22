import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';
import '../cubit/member_actions_cubit.dart';
import 'member_tile.dart';

class ActiveMemberTile extends StatelessWidget {
  const ActiveMemberTile({super.key, required this.member});

  final GroupMember member;

  Future<void> _suspend(BuildContext context) async {
    final t = AppLocalizations.of(context);
    final actions = context.read<MemberActionsCubit>();
    final confirmed = await ConfirmDialog.ask(
      context,
      title: t.suspendTitle,
      message: t.suspendMessage,
      confirmLabel: t.suspend,
    );
    if (confirmed) actions.suspend(member.uid);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return MemberTile(
      member: member,
      trailing: IconButton(
        icon: const Icon(Icons.block_outlined),
        tooltip: t.suspend,
        onPressed: () => _suspend(context),
      ),
    );
  }
}
