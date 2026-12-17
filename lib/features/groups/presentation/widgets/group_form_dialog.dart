import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../cubit/group_form_cubit.dart';
import '../cubit/group_form_state.dart';
import '../utils/group_failure_message.dart';

class GroupFormDialog extends StatelessWidget {
  const GroupFormDialog({
    super.key,
    required this.title,
    required this.submitLabel,
    required this.formKey,
    required this.onSubmit,
    required this.field,
  });

  final String title;
  final String submitLabel;
  final GlobalKey<FormState> formKey;
  final VoidCallback onSubmit;
  final Widget field;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocBuilder<GroupFormCubit, GroupFormState>(
      builder: (context, state) {
        final submitting = state.status == GroupFormStatus.submitting;
        final error = state.error;

        return AlertDialog(
          title: Text(title),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                field,
                if (error != null)
                  Text(
                    error.message(t),
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: submitting ? null : () => Navigator.of(context).pop(),
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: submitting ? null : onSubmit,
              child: submitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(submitLabel),
            ),
          ],
        );
      },
    );
  }
}
