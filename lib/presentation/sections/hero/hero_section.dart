import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/common/animated_background.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/gradient_text.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/social_icon_button.dart';
import '../../widgets/common/typewriter_text.dart';
import 'widgets/availability_badge.dart';
import 'widgets/hero_avatar.dart';
import '../../../core/theme/app_palette.dart';

/// Full-height intro: name, rotating roles, CTAs and animated avatar.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onViewWorkTap,
    required this.onContactTap,
  });

  final VoidCallback onViewWorkTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final horizontalPadding = context.responsive<double>(
      mobile: AppSpacing.lg,
      tablet: AppSpacing.xxl,
      desktop: AppSpacing.xxxl,
    );
    final avatarSize = context.responsive<double>(
      mobile: 240,
      tablet: 280,
      desktop: 400,
    );

    final content = _HeroContent(
      isCentered: isMobile,
      onViewWorkTap: onViewWorkTap,
      onContactTap: onContactTap,
    );
    final avatar = RevealOnScroll(
      delay: AppDurations.stagger * 2,
      offset: const Offset(0.1, 0),
      child: HeroAvatar(size: avatarSize),
    );

    return Stack(
      children: [
        const Positioned.fill(child: AnimatedBackground()),
        SectionContainer(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            AppSizes.navBarHeight + AppSpacing.xxl,
            horizontalPadding,
            AppSpacing.xxxl,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: isMobile ? 0 : context.screenHeight * 0.78,
            ),
            child: Center(
              child: isMobile
                  ? Column(
                      children: [
                        avatar,
                        const SizedBox(height: AppSpacing.xxl),
                        content,
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(flex: 6, child: content),
                        const SizedBox(width: AppSpacing.xl),
                        Expanded(flex: 5, child: Center(child: avatar)),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({
    required this.isCentered,
    required this.onViewWorkTap,
    required this.onContactTap,
  });

  final bool isCentered;
  final VoidCallback onViewWorkTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    const profile = PortfolioData.profile;
    final textAlign = isCentered ? TextAlign.center : TextAlign.start;
    final wrapAlignment =
        isCentered ? WrapAlignment.center : WrapAlignment.start;

    final nameSize = context.responsive<double>(
      mobile: 38,
      tablet: 44,
      desktop: 60,
    );
    final roleSize = context.responsive<double>(
      mobile: 20,
      tablet: 22,
      desktop: 28,
    );

    // Each block reveals with a small stagger for a cascading entrance.
    Widget reveal(int step, Widget child) => RevealOnScroll(
          delay: AppDurations.stagger * step,
          child: child,
        );

    return Column(
      crossAxisAlignment:
          isCentered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Status
        reveal(0, AvailabilityBadge(label: profile.availability)),
        const SizedBox(height: AppSpacing.lg),

        // Greeting + name
        reveal(
          1,
          Text(
            "Hi, I'm",
            textAlign: textAlign,
            style: context.textStyles.title
                .copyWith(color: context.colors.textSecondary),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        reveal(
          2,
          GradientText(
            profile.name,
            textAlign: textAlign,
            style: context.textStyles.display.copyWith(fontSize: nameSize),
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Rotating roles
        reveal(
          3,
          Wrap(
            alignment: wrapAlignment,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'I build ',
                style: context.textStyles.title.copyWith(fontSize: roleSize),
              ),
              TypewriterText(
                words: profile.roles,
                style: context.textStyles.title.copyWith(
                  fontSize: roleSize,
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Tagline
        reveal(
          4,
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
              profile.tagline,
              textAlign: textAlign,
              style: context.textStyles.body.copyWith(fontSize: 17),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),

        // Calls to action
        reveal(
          5,
          Wrap(
            alignment: wrapAlignment,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                label: 'View my work',
                icon: Icons.arrow_forward_rounded,
                onPressed: onViewWorkTap,
              ),
              AppButton.outlined(
                label: 'Get in touch',
                onPressed: onContactTap,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),

        // Socials
        reveal(
          6,
          Wrap(
            alignment: wrapAlignment,
            spacing: AppSpacing.sm + 4,
            children: [
              for (final social in PortfolioData.socials)
                SocialIconButton(social: social),
            ],
          ),
        ),
      ],
    );
  }
}
