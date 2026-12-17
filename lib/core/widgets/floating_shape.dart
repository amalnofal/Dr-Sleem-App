import 'package:material_ui/material_ui.dart';

class FloatingShape extends StatelessWidget {
  const FloatingShape({
    super.key,
    required this.size,
    required this.color,
    this.ring = false,
  });

  final double size;
  final Color color;
  final bool ring;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ring ? null : color,
        border: ring ? Border.all(color: color, width: 2) : null,
      ),
      child: SizedBox.square(dimension: size),
    );
  }
}
