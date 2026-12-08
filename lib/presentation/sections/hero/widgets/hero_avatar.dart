import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../data/portfolio_data.dart';
import '../../../../core/theme/app_palette.dart';

/// Profile photo inside a rotating gradient ring, with floating tech badges.
class HeroAvatar extends StatefulWidget {
  const HeroAvatar({super.key, required this.size});

  final double size;

  @override
  State<HeroAvatar> createState() => _HeroAvatarState();
}

class _HeroAvatarState extends State<HeroAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final badgeSize = size * 0.17;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Glow
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: context.colors.primary.withValues(alpha: 0.25),
                    blurRadius: size * 0.25,
                  ),
                ],
              ),
            ),
          ),

          // Rotating ring
          Positioned.fill(
            child: RotationTransition(
              turns: _controller,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      context.colors.primary,
                      context.colors.secondary,
                      context.colors.accent,
                      context.colors.primary,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Photo
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: ClipOval(
                child: ColoredBox(
                  color: context.colors.surface,
                  // The avatar is a pre-cropped square headshot.
                  child: Image.asset(
                    PortfolioData.profile.avatar,
                    fit: BoxFit.cover,
                    cacheWidth: 800,
                    semanticLabel: PortfolioData.profile.name,
                  ),
                ),
              ),
            ),
          ),

          // Floating badges
          _FloatingBadge(
            animation: _controller,
            phase: 0,
            top: size * 0.06,
            left: -badgeSize * 0.1,
            size: badgeSize,
            icon: 'assets/flutter.png',
          ),
          _FloatingBadge(
            animation: _controller,
            phase: math.pi,
            bottom: size * 0.08,
            right: -badgeSize * 0.1,
            size: badgeSize,
            icon: 'assets/dart.png',
          ),
        ],
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({
    required this.animation,
    required this.phase,
    required this.size,
    required this.icon,
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  final Animation<double> animation;
  final double phase;
  final double size;
  final String icon;
  final double? top;
  final double? left;
  final double? right;
  final double? bottom;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          final dy = math.sin(animation.value * 4 * math.pi + phase) * 8;
          return Transform.translate(offset: Offset(0, dy), child: child);
        },
        child: Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(size * 0.24),
          decoration: BoxDecoration(
            color: context.colors.surfaceLight,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: context.colors.border),
            boxShadow: [
              BoxShadow(
                color: context.colors.shadow,
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Image.asset(icon),
        ),
      ),
    );
  }
}
