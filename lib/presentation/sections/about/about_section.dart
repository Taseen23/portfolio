import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/common/responsive_grid.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/section_header.dart';
import 'widgets/highlight_item.dart';
import 'widgets/stat_card.dart';
import '../../../core/theme/app_palette.dart';

/// Short bio, focus areas and animated stats.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    const profile = PortfolioData.profile;

    final bio = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final paragraph in profile.about) ...[
          RevealOnScroll(
              child: Text(paragraph, style: context.textStyles.body)),
          const SizedBox(height: AppSpacing.md),
        ],
        const SizedBox(height: AppSpacing.sm),
        for (var i = 0; i < profile.highlights.length; i++)
          RevealOnScroll(
            delay: AppDurations.stagger * i,
            child: HighlightItem(text: profile.highlights[i]),
          ),
      ],
    );

    final statCards = [
      StatCard(
        value: PortfolioData.projects.length,
        suffix: '+',
        label: 'Featured projects',
        delay: Duration.zero,
      ),
      StatCard(
        value: PortfolioData.techStack.length,
        suffix: '+',
        label: 'Technologies',
        delay: AppDurations.stagger,
      ),
      StatCard(
        value: PortfolioData.platforms.length,
        label: 'Platforms targeted',
        delay: AppDurations.stagger * 2,
      ),
      StatCard(
        value: PortfolioData.maintainedProducts.length,
        suffix: '+',
        label: 'Products maintained',
        delay: AppDurations.stagger * 3,
      ),
    ];

    final stats = ResponsiveGrid(
      columns: context.responsive(mobile: 2, tablet: 4, desktop: 2),
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: statCards,
    );

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: 1,
            eyebrow: 'About me',
            title: 'Turning ideas into polished apps',
          ),
          if (context.isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: bio),
                const SizedBox(width: AppSpacing.xxxl),
                Expanded(flex: 5, child: stats),
              ],
            )
          else ...[
            bio,
            const SizedBox(height: AppSpacing.xl),
            stats,
          ],
        ],
      ),
    );
  }
}
