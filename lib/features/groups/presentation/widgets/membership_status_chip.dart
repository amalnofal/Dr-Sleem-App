import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/group_member.dart';

class MembershipStatusChip extends StatelessWidget {
  const MembershipStatusChip({super.key, required this.status});

  final MembershipStatus status;

  @override
  Widget build(BuildContext context) {
    if (status == MembershipStatus.active) return const SizedBox.shrink();

    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isPending = status == MembershipStatus.pending;
    final color = isPending ? AppColors.sodiumYellow : theme.colorScheme.error;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 8,
          vertical: 2,
        ),
        child: Text(
          isPending ? t.statusPending : t.statusRemoved,
          style: theme.textTheme.labelSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
