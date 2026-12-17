import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/animated_background.dart';
import 'auth_brand_panel.dart';
import 'auth_form_content.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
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
    final content = AuthFormContent(
      title: title,
      subtitle: subtitle,
      children: children,
    );

    return Scaffold(
      body: switch (context.screenSize) {
        ScreenSize.compact => SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.all(20),
              child: content,
            ),
          ),
        ScreenSize.medium => Stack(
            children: [
              const Positioned.fill(child: AnimatedBackground()),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.all(32),
                        child: content,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ScreenSize.expanded => Row(
            children: [
              const Expanded(flex: 5, child: AuthBrandPanel()),
              Expanded(
                flex: 4,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsetsDirectional.all(40),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: content,
                    ),
                  ),
                ),
              ),
            ],
          ),
      },
    );
  }
}
