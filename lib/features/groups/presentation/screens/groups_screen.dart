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
import '../widgets/choose_grade_view.dart';
import '../widgets/create_group_dialog.dart';
import '../widgets/groups_grid.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key, required this.user});

  final AppUser user;

  Stream<List<Group>> _watchGroups(GroupsRepository repository) {
    return user.isTeacher
        ? repository.watchTeacherGroups(user.uid)
        : repository.watchStudentGroups(user.uid);
  }

  void _openCreateDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => CreateGroupDialog(teacherId: user.uid),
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
        floatingActionButton: user.isTeacher
            ? FloatingActionButton.extended(
                onPressed: () => _openCreateDialog(context),
                icon: const Icon(Icons.add),
                label: Text(t.createGroup),
              )
            : null,
        body: WatchView<List<Group>>(
          builder: (context, groups) => !user.isTeacher && groups.isEmpty
              ? ChooseGradeView(student: user)
              : GroupsGrid(groups: groups, isTeacher: user.isTeacher),
        ),
      ),
    );
  }
}
