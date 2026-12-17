import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/locale/locale_cubit.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/screens/auth_gate.dart';
import 'features/auth/presentation/screens/reset_password_screen.dart';
import 'l10n/gen/app_localizations.dart';

class DrSleemApp extends StatelessWidget {
  const DrSleemApp({super.key, this.resetCode});

  final String? resetCode;

  @override
  Widget build(BuildContext context) {
    final code = resetCode;

    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) => MaterialApp(
        onGenerateTitle: (c) => AppLocalizations.of(c).appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: code == null ? const AuthGate() : ResetPasswordScreen(code: code),
      ),
    );
  }
}
