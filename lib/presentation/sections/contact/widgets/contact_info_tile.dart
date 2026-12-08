import 'package:flutter/material.dart';

import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../../core/theme/app_palette.dart';

/// Icon + label + value row; tappable when [onTap] is set.
class ContactInfoTile extends StatelessWidget {
  const ContactInfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor:
          onTap == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
      builder: (context, isHovered) {
        final isActive = isHovered && onTap != null;

        return GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              AnimatedContainer(
                duration: AppDurations.fast,
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  gradient: isActive ? context.colors.primaryGradient : null,
                  color: isActive ? null : context.colors.surfaceLight,
                  border: Border.all(color: context.colors.border),
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: isActive
                      ? context.colors.onPrimary
                      : context.colors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: context.textStyles.bodySmall),
                    Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.body.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
