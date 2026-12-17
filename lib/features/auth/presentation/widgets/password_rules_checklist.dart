import 'package:material_ui/material_ui.dart';

import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/policies/password_policy.dart';
import 'password_rule_tile.dart';

class PasswordRulesChecklist extends StatelessWidget {
  const PasswordRulesChecklist({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            for (final rule in PasswordRule.values)
              PasswordRuleTile(
                text: _label(t, rule),
                satisfied: PasswordPolicy.isSatisfied(rule, value.text),
              ),
          ],
        );
      },
    );
  }

  String _label(AppLocalizations t, PasswordRule rule) {
    return switch (rule) {
      PasswordRule.minLength => t.passwordRuleLength(PasswordPolicy.minLength),
      PasswordRule.hasLowercase => t.passwordRuleLowercase,
      PasswordRule.hasNumber => t.passwordRuleNumber,
    };
  }
}
