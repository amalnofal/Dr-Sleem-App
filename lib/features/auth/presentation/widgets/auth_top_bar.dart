import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/language_toggle_button.dart';

class AuthTopBar extends StatelessWidget {
  const AuthTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (Navigator.canPop(context)) const BackButton(),
        const Spacer(),
        const LanguageToggleButton(),
      ],
    );
  }
}
