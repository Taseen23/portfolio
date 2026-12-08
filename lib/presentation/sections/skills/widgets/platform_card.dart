import 'package:flutter/material.dart';

import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../data/models/skill.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../../core/theme/app_palette.dart';

/// Card describing one target platform.
class PlatformCard extends StatelessWidget {
  const PlatformCard({super.key, required this.skill});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, isHovered) {
        return GlassCard(
          isHighlighted: isHovered,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: AppDurations.medium,
                width: 52,
                height: 52,
                padding: const EdgeInsets.all(AppSpacing.sm + 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  gradient: isHovered ? context.colors.primaryGradient : null,
                  color: isHovered ? null : context.colors.background,
                  border: Border.all(color: context.colors.border),
                ),
                // Platform icons are monochrome; tint them for the theme.
                child: Image.asset(
                  skill.icon,
                  color: isHovered
                      ? context.colors.onPrimary
                      : context.colors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg - 4),
              Text(skill.title, style: context.textStyles.title),
              const SizedBox(height: AppSpacing.sm),
              Text(skill.description, style: context.textStyles.bodySmall),
            ],
          ),
        );
      },
    );
  }
}
