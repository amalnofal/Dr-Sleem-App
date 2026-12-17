import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/repositories/groups_repository.dart';
import '../cubit/group_form_cubit.dart';
import '../cubit/group_form_state.dart';
import 'group_form_dialog.dart';

class CreateGroupDialog extends StatefulWidget {
  const CreateGroupDialog({super.key, required this.teacherId});

  final String teacherId;

  @override
  State<CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _CreateGroupDialogState extends State<CreateGroupDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  late final GroupFormCubit _cubit =
      GroupFormCubit(context.read<GroupsRepository>());

  @override
  void dispose() {
    _name.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _cubit.createGroup(teacherId: widget.teacherId, name: _name.text);
  }

  void _onSuccess() {
    final t = AppLocalizations.of(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.groupCreated)),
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
          title: t.createGroup,
          submitLabel: t.create,
          formKey: _formKey,
          onSubmit: _submit,
          field: TextFormField(
            controller: _name,
            autofocus: true,
            maxLength: 60,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(labelText: t.groupNameLabel),
            validator: (value) =>
                (value?.trim().isEmpty ?? true) ? t.requiredField : null,
          ),
        ),
      ),
    );
  }
}
