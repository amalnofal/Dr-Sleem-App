import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubit/watch_cubit.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/watch_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group.dart';
import '../../domain/entities/group_member.dart';
import '../../domain/repositories/groups_repository.dart';
import '../widgets/group_code_card.dart';
import '../widgets/members_list.dart';

class GroupDetailsScreen extends StatelessWidget {
  const GroupDetailsScreen({super.key, required this.group});

  final Group group;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider(
      create: (context) => WatchCubit<List<GroupMember>>(
        context.read<GroupsRepository>().watchMembers(group.id),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text(group.name)),
        body: ContentWidth(
          child: ListView(
            padding: EdgeInsetsDirectional.all(context.isCompact ? 16 : 32),
            children: [
              GroupCodeCard(code: group.joinCode),
              const SizedBox(height: 24),
              Text(t.members, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              WatchView<List<GroupMember>>(
                builder: (context, members) => MembersList(members: members),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
