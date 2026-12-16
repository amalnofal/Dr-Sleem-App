import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';

class AuthBrandPanel extends StatelessWidget {
  const AuthBrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final onPrimary = theme.colorScheme.onPrimary;

    return ColoredBox(
      color: theme.colorScheme.primary,
      child: Center(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(48),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Icon(Icons.science_outlined, size: 64, color: onPrimary),
              Text(
                t.appName,
                style: theme.textTheme.displaySmall?.copyWith(
                  color: onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                t.brandTagline,
                style: theme.textTheme.titleMedium?.copyWith(color: onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
