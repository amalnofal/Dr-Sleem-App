import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubit/watch_cubit.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/groups_repository.dart';
import '../cubit/group_form_cubit.dart';
import '../cubit/group_form_state.dart';
import '../utils/group_failure_message.dart';
import 'grade_choices.dart';

class ChooseGradeView extends StatefulWidget {
  const ChooseGradeView({super.key, required this.student});

  final AppUser student;

  @override
  State<ChooseGradeView> createState() => _ChooseGradeViewState();
}

class _ChooseGradeViewState extends State<ChooseGradeView> {
  late final GroupFormCubit _cubit =
      GroupFormCubit(context.read<GroupsRepository>());

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _showError(BuildContext context, GroupFormState state) {
    final error = state.error;
    if (error == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(error.message(AppLocalizations.of(context)))),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocListener<GroupFormCubit, GroupFormState>(
        listenWhen: (previous, current) =>
            current.status == GroupFormStatus.failure,
        listener: _showError,
        child: BlocProvider(
          create: (context) => WatchCubit<List<Group>>(
            context.read<GroupsRepository>().watchAllGroups(),
          ),
          child: GradeChoices(student: widget.student),
        ),
      ),
    );
  }
}
