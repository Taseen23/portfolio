import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../data/models/app_section.dart';
import '../../../data/portfolio_data.dart';
import '../common/app_button.dart';
import '../common/site_logo.dart';
import '../common/social_icon_button.dart';
import '../../../core/theme/app_palette.dart';

/// Slide-in navigation for mobile and tablet.
class MobileDrawer extends StatelessWidget {
  const MobileDrawer({
    super.key,
    required this.activeSection,
    required this.onSectionTap,
  });

  final ValueListenable<AppSection> activeSection;
  final ValueChanged<AppSection> onSectionTap;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                children: [
                  const SiteLogo(),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              // Links
              ValueListenableBuilder<AppSection>(
                valueListenable: activeSection,
                builder: (context, active, _) {
                  return Column(
                    children: [
                      for (final section in AppSection.values)
                        _DrawerItem(
                          section: section,
                          isActive: section == active,
                          onTap: () => onSectionTap(section),
                        ),
                    ],
                  );
                },
              ),
              const Spacer(),

              // Footer
              AppButton(
                label: 'Hire me',
                icon: Icons.arrow_forward_rounded,
                expand: true,
                onPressed: () => onSectionTap(AppSection.contact),
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.sm + 4,
                children: [
                  for (final social in PortfolioData.socials)
                    SocialIconButton(social: social, size: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.section,
    required this.isActive,
    required this.onTap,
  });

  final AppSection section;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        isActive ? context.colors.primary : context.colors.textSecondary;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AnimatedContainer(
            duration: AppDurations.fast,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md - 2,
            ),
            decoration: BoxDecoration(
              color: isActive
                  ? context.colors.primary.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Icon(section.icon, color: color, size: 20),
                const SizedBox(width: AppSpacing.md),
                Text(
                  section.label,
                  style: context.textStyles.body.copyWith(
                    color: isActive ? context.colors.textPrimary : color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
