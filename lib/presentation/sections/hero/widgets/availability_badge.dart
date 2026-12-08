import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/app_palette.dart';

/// Pill with a pulsing green dot, e.g. "Available for work".
class AvailabilityBadge extends StatefulWidget {
  const AvailabilityBadge({super.key, required this.label});

  final String label;

  @override
  State<AvailabilityBadge> createState() => _AvailabilityBadgeState();
}

class _AvailabilityBadgeState extends State<AvailabilityBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: context.colors.success.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border:
            Border.all(color: context.colors.success.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 16,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 8 + 8 * _pulse.value,
                      height: 8 + 8 * _pulse.value,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colors.success
                            .withValues(alpha: 0.5 * (1 - _pulse.value)),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colors.success,
                      ),
                      child: const SizedBox.square(dimension: 8),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              widget.label,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.success,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
