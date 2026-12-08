import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import 'hover_builder.dart';
import '../../../core/theme/app_palette.dart';

enum AppButtonVariant { primary, outlined }

/// Pill button with gradient fill (primary) or outline, plus hover lift.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.expand = false,
    this.compact = false,
  });

  const AppButton.outlined({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    this.compact = false,
  }) : variant = AppButtonVariant.outlined;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool expand;
  final bool compact;

  bool get _isPrimary => variant == AppButtonVariant.primary;

  @override
  Widget build(BuildContext context) {
    final foreground =
        _isPrimary ? context.colors.onPrimary : context.colors.textPrimary;

    return HoverBuilder(
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: AppDurations.fast,
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, isHovered ? -3 : 0, 0),
          decoration: BoxDecoration(
            gradient: _isPrimary ? context.colors.primaryGradient : null,
            color: _isPrimary
                ? null
                : (isHovered
                    ? context.colors.surfaceLight
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: _isPrimary
                ? null
                : Border.all(
                    color: isHovered
                        ? context.colors.primary
                        : context.colors.border,
                  ),
            boxShadow: [
              if (_isPrimary)
                BoxShadow(
                  color: context.colors.primary
                      .withValues(alpha: isHovered ? 0.45 : 0.2),
                  blurRadius: isHovered ? 28 : 16,
                  offset: const Offset(0, 8),
                ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: isLoading ? null : onPressed,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? AppSpacing.lg - 4 : AppSpacing.xl - 4,
                  vertical: compact ? AppSpacing.sm + 4 : AppSpacing.md,
                ),
                child: Row(
                  mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isLoading)
                      SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: foreground,
                        ),
                      )
                    else
                      Text(
                        label,
                        style: context.textStyles.button
                            .copyWith(color: foreground),
                      ),
                    if (icon != null && !isLoading) ...[
                      const SizedBox(width: AppSpacing.sm),
                      AnimatedSlide(
                        duration: AppDurations.fast,
                        offset: Offset(isHovered ? 0.2 : 0, 0),
                        child: Icon(icon, size: 18, color: foreground),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
