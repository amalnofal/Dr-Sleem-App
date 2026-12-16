import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/repositories/auth_repository.dart';
import '../cubit/auth_form_cubit.dart';
import '../widgets/auth_form_listener.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/email_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  late final AuthFormCubit _cubit =
      AuthFormCubit(context.read<AuthRepository>());

  @override
  void dispose() {
    _email.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _cubit.sendPasswordReset(_email.text);
  }

  void _onSuccess() {
    final t = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.resetLinkSent)),
    );
    Navigator.of(context).pop();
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
            title: t.forgotPassword,
            subtitle: t.resetPasswordHint,
            children: [
              EmailField(
                controller: _email,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
              ),
              AuthSubmitButton(label: t.sendResetLink, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
