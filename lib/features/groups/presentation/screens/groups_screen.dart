import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubit/watch_cubit.dart';
import '../../../../core/widgets/language_toggle_button.dart';
import '../../../../core/widgets/watch_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/groups_repository.dart';
import '../widgets/create_group_dialog.dart';
import '../widgets/groups_grid.dart';
import '../widgets/join_group_dialog.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key, required this.user});

  final AppUser user;

  Stream<List<Group>> _watchGroups(GroupsRepository repository) {
    return user.isTeacher
        ? repository.watchTeacherGroups(user.uid)
        : repository.watchStudentGroups(user.uid);
  }

  void _openDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => user.isTeacher
          ? CreateGroupDialog(teacherId: user.uid)
          : JoinGroupDialog(student: user),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider(
      create: (context) => WatchCubit<List<Group>>(
        _watchGroups(context.read<GroupsRepository>()),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.groups),
          actions: [
            const LanguageToggleButton(),
            TextButton(
              onPressed: () => context.read<AuthCubit>().signOut(),
              child: Text(t.logout),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openDialog(context),
          icon: Icon(user.isTeacher ? Icons.add : Icons.login),
          label: Text(user.isTeacher ? t.createGroup : t.joinGroup),
        ),
        body: WatchView<List<Group>>(
          builder: (context, groups) =>
              GroupsGrid(groups: groups, isTeacher: user.isTeacher),
        ),
      ),
    );
  }
}
