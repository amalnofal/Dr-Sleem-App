import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../utils/auth_validators.dart';

class NameFields extends StatelessWidget {
  const NameFields({
    super.key,
    required this.firstName,
    required this.lastName,
  });

  final TextEditingController firstName;
  final TextEditingController lastName;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final first = TextFormField(
      controller: firstName,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(labelText: t.firstName),
      validator: (value) => AuthValidators.notEmpty(t, value),
    );
    final last = TextFormField(
      controller: lastName,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: t.lastName,
        hintText: t.lastNameHint,
      ),
      validator: (value) => AuthValidators.notEmpty(t, value),
    );

    if (context.isCompact) {
      return Column(spacing: 16, children: [first, last]);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [Expanded(child: first), Expanded(child: last)],
    );
  }
}
