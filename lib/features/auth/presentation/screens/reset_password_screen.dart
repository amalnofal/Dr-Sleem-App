import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/repositories/auth_repository.dart';
import '../cubit/auth_form_cubit.dart';
import '../widgets/auth_form_listener.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/password_field.dart';
import '../widgets/password_rules_checklist.dart';
import 'auth_gate.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.code});

  final String code;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  late final AuthFormCubit _cubit =
      AuthFormCubit(context.read<AuthRepository>());

  @override
  void dispose() {
    _password.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _cubit.confirmPasswordReset(
      code: widget.code,
      newPassword: _password.text,
    );
  }

  void _onSuccess() {
    final t = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.passwordChanged)),
    );
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const AuthGate()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _cubit,
      child: AuthFormListener(
        onSuccess: _onSuccess,
        child: Form(
          key: _formKey,
          child: AuthScaffold(
            title: t.resetPasswordTitle,
            children: [
              PasswordField(
                controller: _password,
                label: t.newPassword,
                isNewPassword: true,
                onSubmitted: (_) => _submit(),
              ),
              PasswordRulesChecklist(controller: _password),
              AuthSubmitButton(label: t.savePassword, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
