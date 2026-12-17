import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'floating_shape.dart';

class _ShapeSpec {
  const _ShapeSpec({
    required this.alignment,
    required this.size,
    required this.color,
    required this.drift,
    required this.phase,
    this.ring = false,
  });

  final Alignment alignment;
  final double size;
  final Color color;
  final Offset drift;
  final double phase;
  final bool ring;

  Offset offsetAt(double progress) {
    final angle = 2 * math.pi * (progress + phase);
    return Offset(drift.dx * math.sin(angle), drift.dy * math.cos(angle));
  }
}

final _shapes = <_ShapeSpec>[
  _ShapeSpec(
    alignment: const Alignment(-0.9, -0.85),
    size: 240,
    color: Colors.white.withValues(alpha: 0.08),
    drift: const Offset(18, 26),
    phase: 0,
  ),
  _ShapeSpec(
    alignment: const Alignment(0.95, -0.35),
    size: 130,
    color: Colors.white.withValues(alpha: 0.25),
    drift: const Offset(14, 12),
    phase: 0.25,
    ring: true,
  ),
  _ShapeSpec(
    alignment: const Alignment(-0.7, 0.9),
    size: 170,
    color: Colors.white.withValues(alpha: 0.18),
    drift: const Offset(16, 18),
    phase: 0.5,
    ring: true,
  ),
  _ShapeSpec(
    alignment: const Alignment(0.8, 0.8),
    size: 280,
    color: Colors.white.withValues(alpha: 0.06),
    drift: const Offset(22, 16),
    phase: 0.75,
  ),
  _ShapeSpec(
    alignment: const Alignment(0.35, -0.7),
    size: 26,
    color: AppColors.sodiumYellow.withValues(alpha: 0.6),
    drift: const Offset(10, 14),
    phase: 0.4,
  ),
];

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.disableAnimationsOf(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [AppColors.deepBlue, AppColors.lagoon],
        ),
      ),
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Stack(
              children: [
                for (final shape in _shapes)
                  Align(
                    alignment: shape.alignment,
                    child: Transform.translate(
                      offset: shape.offsetAt(animate ? _controller.value : 0),
                      child: FloatingShape(
                        size: shape.size,
                        color: shape.color,
                        ring: shape.ring,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
