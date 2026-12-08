import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_palette.dart';

/// Rounded surface card with an optional hover glow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.isHighlighted = false,
    this.radius = AppRadius.lg,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool isHighlighted;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.medium,
      curve: Curves.easeOutCubic,
      padding: padding,
      transform: Matrix4.translationValues(0, isHighlighted ? -6 : 0, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.colors.surfaceLight.withValues(alpha: 0.9),
            context.colors.surface.withValues(alpha: 0.9),
          ],
        ),
        border: Border.all(
          color: isHighlighted
              ? context.colors.primary.withValues(alpha: 0.5)
              : context.colors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: isHighlighted
                ? context.colors.primary.withValues(alpha: 0.12)
                : context.colors.shadow,
            blurRadius: isHighlighted ? 40 : 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }
}
