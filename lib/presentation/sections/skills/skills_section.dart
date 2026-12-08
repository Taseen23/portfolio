import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/common/responsive_grid.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/section_header.dart';
import 'widgets/platform_card.dart';
import 'widgets/tech_chip.dart';
import '../../../core/theme/app_palette.dart';

/// Target platforms and tech stack.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: 2,
            eyebrow: 'Skills',
            title: 'What I can do',
            subtitle: 'One codebase, every screen. These are the platforms '
                'I ship to and the tools I use to get there.',
          ),

          // Platforms
          ResponsiveGrid(
            columns: context.responsive(mobile: 1, tablet: 2, desktop: 4),
            spacing: AppSpacing.md + 4,
            runSpacing: AppSpacing.md + 4,
            children: [
              for (var i = 0; i < PortfolioData.platforms.length; i++)
                RevealOnScroll(
                  delay: AppDurations.stagger * i,
                  child: PlatformCard(skill: PortfolioData.platforms[i]),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Tech stack
          RevealOnScroll(
            child: Text('Tech stack', style: context.textStyles.title),
          ),
          const SizedBox(height: AppSpacing.lg - 4),
          Wrap(
            spacing: AppSpacing.sm + 4,
            runSpacing: AppSpacing.sm + 4,
            children: [
              for (var i = 0; i < PortfolioData.techStack.length; i++)
                RevealOnScroll(
                  delay: AppDurations.stagger * (i ~/ 2),
                  child: TechChip(skill: PortfolioData.techStack[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
