import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/cards/project_card.dart';
import '../../widgets/common/responsive_grid.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/section_header.dart';
import 'widgets/service_card.dart';
import '../../../core/theme/app_palette.dart';

/// Products I provide ongoing support, feature updates and maintenance for.
class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    const services = PortfolioData.supportServices;
    const products = PortfolioData.maintainedProducts;

    return SectionContainer(
      color: context.colors.surface.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: 4,
            eyebrow: 'Support & Maintenance',
            title: 'Products I keep evolving',
            subtitle: 'Live products where I provide ongoing project support, '
                'ship regular updates with new features, and handle '
                'maintenance.',
          ),

          // What I do
          ResponsiveGrid(
            columns: context.responsive(mobile: 1, tablet: 3, desktop: 3),
            spacing: AppSpacing.md + 4,
            runSpacing: AppSpacing.md + 4,
            children: [
              for (var i = 0; i < services.length; i++)
                RevealOnScroll(
                  delay: AppDurations.stagger * i,
                  child: ServiceCard(service: services[i]),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Products
          RevealOnScroll(
            child: Text('Maintained products', style: context.textStyles.title),
          ),
          const SizedBox(height: AppSpacing.lg - 4),
          ResponsiveGrid(
            columns: context.responsive(mobile: 1, tablet: 2, desktop: 3),
            children: [
              for (var i = 0; i < products.length; i++)
                RevealOnScroll(
                  delay: AppDurations.stagger * (i % 3),
                  child: ProjectCard(project: products[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
