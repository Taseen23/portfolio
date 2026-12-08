import 'package:flutter/foundation.dart';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/app_section.dart';
import '../common/app_button.dart';
import '../common/hover_builder.dart';
import '../common/site_logo.dart';
import '../../../core/theme/app_palette.dart';

/// Sticky, blurred top bar with active-section links and a scroll progress line.
class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.activeSection,
    required this.scrollProgress,
    required this.onSectionTap,
    required this.onMenuTap,
  });

  final ValueListenable<AppSection> activeSection;
  final ValueListenable<double> scrollProgress;
  final ValueChanged<AppSection> onSectionTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = context.responsive<double>(
      mobile: AppSpacing.lg,
      tablet: AppSpacing.xxl,
      desktop: AppSpacing.xxxl,
    );

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: AppSizes.navBarHeight,
          decoration: BoxDecoration(
            color: context.colors.background.withValues(alpha: 0.72),
            border: Border(bottom: BorderSide(color: context.colors.border)),
          ),
          child: Stack(
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.maxContentWidth,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Row(
                      children: [
                        SiteLogo(onTap: () => onSectionTap(AppSection.home)),
                        const Spacer(),
                        if (context.isDesktop)
                          _DesktopLinks(
                            activeSection: activeSection,
                            onSectionTap: onSectionTap,
                          )
                        else
                          IconButton(
                            tooltip: 'Menu',
                            onPressed: onMenuTap,
                            icon: const Icon(Icons.menu_rounded),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _ScrollProgressLine(progress: scrollProgress),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopLinks extends StatelessWidget {
  const _DesktopLinks({
    required this.activeSection,
    required this.onSectionTap,
  });

  final ValueListenable<AppSection> activeSection;
  final ValueChanged<AppSection> onSectionTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppSection>(
      valueListenable: activeSection,
      builder: (context, active, _) {
        return Row(
          children: [
            for (final section in AppSection.values)
              _NavLink(
                label: section.label,
                isActive: section == active,
                onTap: () => onSectionTap(section),
              ),
            const SizedBox(width: AppSpacing.md),
            AppButton(
              label: 'Hire me',
              compact: true,
              onPressed: () => onSectionTap(AppSection.contact),
            ),
          ],
        );
      },
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (context, isHovered) {
        final isHighlighted = isActive || isHovered;

        return GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md - 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: AppDurations.fast,
                  style: context.textStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isHighlighted
                        ? context.colors.textPrimary
                        : context.colors.textSecondary,
                  ),
                  child: Text(label),
                ),
                const SizedBox(height: AppSpacing.xs),
                AnimatedContainer(
                  duration: AppDurations.medium,
                  curve: Curves.easeOutCubic,
                  height: 2,
                  width: isActive ? 20 : (isHovered ? 10 : 0),
                  decoration: BoxDecoration(
                    gradient: context.colors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ScrollProgressLine extends StatelessWidget {
  const _ScrollProgressLine({required this.progress});

  final ValueListenable<double> progress;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) {
        return Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: value,
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: context.colors.primaryGradient,
              ),
            ),
          ),
        );
      },
    );
  }
}
