import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/site_logo.dart';
import '../../../core/theme/app_palette.dart';

/// Bottom bar with logo, copyright and a back-to-top link.
class FooterSection extends StatelessWidget {
  const FooterSection({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final copyright = Text(
      '© $year ${PortfolioData.profile.name}. Built with Flutter.',
      textAlign: TextAlign.center,
      style: context.textStyles.bodySmall,
    );
    final backToTop = TextButton.icon(
      onPressed: onBackToTop,
      icon: const Icon(Icons.arrow_upward_rounded, size: 16),
      label: const Text('Back to top'),
      style:
          TextButton.styleFrom(foregroundColor: context.colors.textSecondary),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.border)),
      ),
      child: SectionContainer(
        padding: EdgeInsets.symmetric(
          horizontal: context.responsive<double>(
            mobile: AppSpacing.lg,
            desktop: AppSpacing.xxxl,
          ),
          vertical: AppSpacing.xl,
        ),
        child: context.isMobile
            ? Column(
                children: [
                  SiteLogo(onTap: onBackToTop),
                  const SizedBox(height: AppSpacing.md),
                  copyright,
                  const SizedBox(height: AppSpacing.sm),
                  backToTop,
                ],
              )
            : Row(
                children: [
                  SiteLogo(onTap: onBackToTop),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: copyright),
                  const SizedBox(width: AppSpacing.lg),
                  backToTop,
                ],
              ),
      ),
    );
  }
}
