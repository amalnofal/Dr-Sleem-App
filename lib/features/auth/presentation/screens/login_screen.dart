import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/repositories/auth_repository.dart';
import '../cubit/auth_form_cubit.dart';
import '../widgets/auth_form_listener.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late final AuthFormCubit _cubit =
      AuthFormCubit(context.read<AuthRepository>());

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _cubit.signIn(email: _email.text, password: _password.text);
  }

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _cubit,
      child: AuthFormListener(
        child: Form(
          key: _formKey,
          child: AuthScaffold(
            title: t.welcome,
            subtitle: t.loginSubtitle,
            children: [
              EmailField(controller: _email),
              PasswordField(
                controller: _password,
                onSubmitted: (_) => _submit(),
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => _open(const ForgotPasswordScreen()),
                  child: Text(t.forgotPassword),
                ),
              ),
              AuthSubmitButton(label: t.login, onPressed: _submit),
              TextButton(
                onPressed: () => _open(const RegisterScreen()),
                child: Text(t.noAccountYet),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
