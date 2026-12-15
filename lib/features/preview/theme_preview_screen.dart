import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/locale/locale_cubit.dart';
import '../../core/utils/responsive.dart';
import '../../l10n/gen/app_localizations.dart';

/// Temporary screen to check theme, RTL and language switching. Delete in Phase 1.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appName),
        actions: [
          TextButton(
            onPressed: () =>
                context.read<LocaleCubit>().setLocale(Locale(isAr ? 'en' : 'ar')),
            child: Text(t.switchLanguage),
          ),
        ],
      ),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(20),
          children: [
            Text(t.welcome, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        t.liveNow,
                        style: theme.textTheme.labelLarge
                            ?.copyWith(color: theme.colorScheme.onSecondary),
                      ),
                    ),
                    const Spacer(),
                    FilledButton(onPressed: () {}, child: Text(t.joinSession)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(decoration: InputDecoration(labelText: t.email)),
            const SizedBox(height: 16),
            FilledButton(onPressed: () {}, child: Text(t.login)),
          ],
        ),
      ),
    );
  }
}
