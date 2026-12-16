import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../cubit/auth_form_cubit.dart';
import '../cubit/auth_form_state.dart';
import '../utils/auth_failure_message.dart';

class AuthFormListener extends StatelessWidget {
  const AuthFormListener({super.key, required this.child, this.onSuccess});

  final Widget child;
  final VoidCallback? onSuccess;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthFormCubit, AuthFormState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthFormStatus.success) {
          onSuccess?.call();
          return;
        }

        final error = state.error;
        if (state.status == AuthFormStatus.failure && error != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(error.message(AppLocalizations.of(context)))),
            );
        }
      },
      child: child,
    );
  }
}
