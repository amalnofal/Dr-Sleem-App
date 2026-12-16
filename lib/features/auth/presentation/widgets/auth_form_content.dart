import 'package:material_ui/material_ui.dart';

import 'auth_top_bar.dart';

class AuthFormContent extends StatelessWidget {
  const AuthFormContent({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        const AuthTopBar(),
        Text(title, style: textTheme.headlineMedium),
        if (subtitle != null) Text(subtitle!, style: textTheme.bodyMedium),
        ...children,
      ],
    );
  }
}
