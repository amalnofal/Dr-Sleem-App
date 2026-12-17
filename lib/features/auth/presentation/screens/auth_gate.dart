import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../groups/presentation/screens/groups_screen.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import 'login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) => switch (state) {
        AuthUnknown() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        AuthUnauthenticated() => const LoginScreen(),
        AuthAuthenticated(:final user) => GroupsScreen(user: user),
      },
    );
  }
}
