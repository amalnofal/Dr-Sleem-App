import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/language_toggle_button.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/app_user.dart';
import '../cubit/auth_cubit.dart';

class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appName),
        actions: [
          const LanguageToggleButton(),
          TextButton(
            onPressed: () => context.read<AuthCubit>().signOut(),
            child: Text(t.logout),
          ),
        ],
      ),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(20),
          children: [
            Text(
              user.displayName.isEmpty ? user.email : user.displayName,
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Text(user.isTeacher ? t.roleTeacher : t.roleStudent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
