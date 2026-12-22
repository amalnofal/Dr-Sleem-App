import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubit/watch_cubit.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/watch_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group.dart';
import '../../domain/entities/group_member.dart';
import '../../domain/failures/group_failure.dart';
import '../../domain/repositories/groups_repository.dart';
import '../cubit/member_actions_cubit.dart';
import '../utils/group_failure_message.dart';
import '../widgets/members_panel.dart';

class GroupDetailsScreen extends StatelessWidget {
  const GroupDetailsScreen({super.key, required this.group});

  final Group group;

  void _showError(BuildContext context, GroupFailureCode? code) {
    if (code == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(code.message(AppLocalizations.of(context)))),
      );
  }

  @override
  Widget build(BuildContext context) {
    final expanded = context.screenSize == ScreenSize.expanded;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => WatchCubit<List<GroupMember>>(
            context.read<GroupsRepository>().watchMembers(group.id),
          ),
        ),
        BlocProvider(
          create: (context) => MemberActionsCubit(
            context.read<GroupsRepository>(),
            group.id,
          ),
        ),
      ],
      child: BlocListener<MemberActionsCubit, GroupFailureCode?>(
        listenWhen: (previous, current) => current != null,
        listener: _showError,
        child: Scaffold(
          appBar: AppBar(title: Text(group.name)),
          body: ContentWidth(
            maxWidth: expanded ? 1100 : 720,
            child: ListView(
              padding: EdgeInsetsDirectional.all(context.isCompact ? 16 : 32),
              children: [
                WatchView<List<GroupMember>>(
                  builder: (context, members) => MembersPanel(members: members),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
