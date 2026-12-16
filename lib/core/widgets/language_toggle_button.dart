import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';
import '../locale/locale_cubit.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return TextButton(
      onPressed: () => context
          .read<LocaleCubit>()
          .setLocale(Locale(isArabic ? 'en' : 'ar')),
      child: Text(t.switchLanguage),
    );
  }
}
