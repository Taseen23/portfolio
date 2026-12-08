import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_palette.dart';

/// Slowly drifting, blurred colour blobs over a subtle dot grid.
class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 20),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _DotGridPainter(color: colors.textPrimary),
          ),
        ),
        RepaintBoundary(
          child: CustomPaint(
            painter: _BlobPainter(animation: _controller, colors: colors),
          ),
        ),
      ],
    );
  }
}

/// Static dot grid; repaints only when the theme colour changes.
class _DotGridPainter extends CustomPainter {
  const _DotGridPainter({required this.color});

  final Color color;

  static const double _gap = 32;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withValues(alpha: 0.05);
    for (double x = 0; x < size.width; x += _gap) {
      for (double y = 0; y < size.height; y += _gap) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Animated blurred blobs, repainted on every animation tick.
class _BlobPainter extends CustomPainter {
  _BlobPainter({required this.animation, required this.colors})
      : super(repaint: animation);

  final Animation<double> animation;
  final AppPalette colors;

  @override
  void paint(Canvas canvas, Size size) {
    final blobs = [
      (color: colors.primary, x: 0.8, y: 0.3, radius: 0.28, phase: 0.0),
      (color: colors.secondary, x: 0.15, y: 0.7, radius: 0.24, phase: 2.1),
      (color: colors.accent, x: 0.55, y: 0.85, radius: 0.22, phase: 4.2),
    ];

    final t = animation.value * 2 * math.pi;
    final base = size.shortestSide;

    for (final blob in blobs) {
      final center = Offset(
        size.width * blob.x + math.cos(t + blob.phase) * base * 0.08,
        size.height * blob.y + math.sin(t + blob.phase) * base * 0.06,
      );
      final paint = Paint()
        ..color = blob.color.withValues(alpha: colors.blobOpacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, base * 0.12);
      canvas.drawCircle(center, base * blob.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BlobPainter oldDelegate) =>
      oldDelegate.colors != colors;
}
