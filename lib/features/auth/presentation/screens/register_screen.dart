import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/policies/phone_policy.dart';
import '../../domain/repositories/auth_repository.dart';
import '../cubit/auth_form_cubit.dart';
import '../widgets/auth_form_listener.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_submit_button.dart';
import '../widgets/email_field.dart';
import '../widgets/name_fields.dart';
import '../widgets/password_field.dart';
import '../widgets/password_rules_checklist.dart';
import '../widgets/phone_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late final AuthFormCubit _cubit =
      AuthFormCubit(context.read<AuthRepository>());

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final name = '${_firstName.text} ${_lastName.text}'
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ');

    _cubit.signUp(
      name: name,
      phone: PhonePolicy.normalize(_phone.text),
      email: _email.text,
      password: _password.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _cubit,
      child: AuthFormListener(
        onSuccess: () =>
            Navigator.of(context).popUntil((route) => route.isFirst),
        child: Form(
          key: _formKey,
          child: AuthScaffold(
            title: t.createAccount,
            children: [
              NameFields(firstName: _firstName, lastName: _lastName),
              PhoneField(controller: _phone),
              EmailField(controller: _email),
              PasswordField(
                controller: _password,
                isNewPassword: true,
                onSubmitted: (_) => _submit(),
              ),
              PasswordRulesChecklist(controller: _password),
              AuthSubmitButton(label: t.createAccount, onPressed: _submit),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(t.haveAccount),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
