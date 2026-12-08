import 'package:flutter/material.dart';

import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../data/models/skill.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../../core/theme/app_palette.dart';

/// Icon + label chip for a technology.
class TechChip extends StatelessWidget {
  const TechChip({super.key, required this.skill});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm + 4,
          ),
          transform: Matrix4.translationValues(0, isHovered ? -3 : 0, 0),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: isHovered ? context.colors.primary : context.colors.border,
            ),
            boxShadow: [
              if (isHovered)
                BoxShadow(
                  color: context.colors.primary.withValues(alpha: 0.2),
                  blurRadius: 20,
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(skill.icon, width: 22, height: 22),
              const SizedBox(width: AppSpacing.sm + 2),
              Text(
                skill.title,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
