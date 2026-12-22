import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/watch_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/group.dart';
import '../cubit/group_form_cubit.dart';
import '../cubit/group_form_state.dart';
import 'group_card.dart';

class GradeChoices extends StatelessWidget {
  const GradeChoices({super.key, required this.student});

  final AppUser student;

  Future<void> _choose(BuildContext context, Group group) async {
    final t = AppLocalizations.of(context);
    final confirmed = await ConfirmDialog.ask(
      context,
      title: group.name,
      message: t.sendRequestMessage,
      confirmLabel: t.sendRequest,
    );
    if (!confirmed || !context.mounted) return;

    context.read<GroupFormCubit>().requestToJoin(
          group: group,
          uid: student.uid,
          displayName: student.displayName,
          phone: student.phone,
          email: student.email,
        );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final padding = context.isCompact ? 16.0 : 32.0;

    return ContentWidth(
      maxWidth: 1100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(padding, padding, padding, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(t.chooseGradeTitle, style: textTheme.headlineSmall),
                Text(t.chooseGradeHint, style: textTheme.bodyMedium),
              ],
            ),
          ),
          Expanded(
            child: WatchView<List<Group>>(
              builder: (context, groups) {
                if (groups.isEmpty) {
                  return EmptyState(
                    icon: Icons.school_outlined,
                    message: t.noGradesYet,
                  );
                }

                return BlocBuilder<GroupFormCubit, GroupFormState>(
                  builder: (context, state) {
                    final submitting =
                        state.status == GroupFormStatus.submitting;

                    return GridView.builder(
                      padding: EdgeInsetsDirectional.all(padding),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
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
                          onTap: submitting
                              ? null
                              : () => _choose(context, group),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
