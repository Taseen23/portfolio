import 'package:flutter/material.dart';

import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../data/models/service.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../../core/theme/app_palette.dart';

/// Icon, title and description for one service offering.
class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.service});

  final Service service;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, isHovered) {
        return GlassCard(
          isHighlighted: isHovered,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: AppDurations.medium,
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  gradient: isHovered ? context.colors.primaryGradient : null,
                  color: isHovered
                      ? null
                      : context.colors.primary.withValues(alpha: 0.12),
                ),
                child: Icon(
                  service.icon,
                  color: isHovered
                      ? context.colors.onPrimary
                      : context.colors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      style: context.textStyles.title.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: AppSpacing.xs + 2),
                    Text(service.description,
                        style: context.textStyles.bodySmall),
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
