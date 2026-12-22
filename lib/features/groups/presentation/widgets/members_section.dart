import 'package:material_ui/material_ui.dart';

class MembersSection extends StatelessWidget {
  const MembersSection({
    super.key,
    required this.title,
    required this.tiles,
    this.emptyText,
  });

  final String title;
  final List<Widget> tiles;
  final String? emptyText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
          child: Text('$title (${tiles.length})', style: textTheme.titleMedium),
        ),
        if (tiles.isEmpty && emptyText != null)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: Text(emptyText!),
          ),
        if (tiles.isNotEmpty)
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (var i = 0; i < tiles.length; i++) ...[
                    if (i > 0)
                      const Divider(
                        indent: 16,
                        endIndent: 16,
                      ),
                    tiles[i],
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
