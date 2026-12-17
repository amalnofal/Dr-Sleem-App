import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/animated_background.dart';
import '../../../../l10n/gen/app_localizations.dart';

class AuthBrandPanel extends StatelessWidget {
  const AuthBrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        const Positioned.fill(child: AnimatedBackground()),
        Center(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                const Icon(Icons.school_outlined, size: 64, color: Colors.white),
                Text(
                  t.appName,
                  style: textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  t.brandTagline,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
