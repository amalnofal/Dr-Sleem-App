import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/policies/join_code.dart';
import '../../domain/repositories/groups_repository.dart';
import '../cubit/group_form_cubit.dart';
import '../cubit/group_form_state.dart';
import 'group_form_dialog.dart';

class JoinGroupDialog extends StatefulWidget {
  const JoinGroupDialog({super.key, required this.student});

  final AppUser student;

  @override
  State<JoinGroupDialog> createState() => _JoinGroupDialogState();
}

class _JoinGroupDialogState extends State<JoinGroupDialog> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();
  late final GroupFormCubit _cubit =
      GroupFormCubit(context.read<GroupsRepository>());

  @override
  void dispose() {
    _code.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _cubit.joinGroup(
      uid: widget.student.uid,
      displayName: widget.student.displayName,
      code: _code.text,
    );
  }

  void _onSuccess() {
    final t = AppLocalizations.of(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.groupJoined)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _cubit,
      child: BlocListener<GroupFormCubit, GroupFormState>(
        listenWhen: (previous, current) =>
            current.status == GroupFormStatus.success,
        listener: (context, state) => _onSuccess(),
        child: GroupFormDialog(
          title: t.joinGroup,
          submitLabel: t.join,
          formKey: _formKey,
          onSubmit: _submit,
          field: TextFormField(
            controller: _code,
            autofocus: true,
            maxLength: JoinCode.length,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: t.groupCodeLabel,
              hintText: t.groupCodeHint,
            ),
            validator: (value) => JoinCode.normalize(value ?? '') == null
                ? t.errorInvalidGroupCode
                : null,
          ),
        ),
      ),
    );
  }
}
