import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class PasswordRuleTile extends StatelessWidget {
  const PasswordRuleTile({
    super.key,
    required this.text,
    required this.satisfied,
  });

  final String text;
  final bool satisfied;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = satisfied
        ? AppColors.indicatorGreen
        : theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return Row(
      spacing: 8,
      children: [
        Icon(
          satisfied ? Icons.check_circle : Icons.circle_outlined,
          size: 18,
          color: color,
        ),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
