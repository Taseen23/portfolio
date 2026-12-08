import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/url_helper.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/common/glass_card.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/section_header.dart';
import '../../widgets/common/social_icon_button.dart';
import 'widgets/contact_form.dart';
import 'widgets/contact_info_tile.dart';
import '../../../core/theme/app_palette.dart';

/// Contact details alongside a validated message form.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    const profile = PortfolioData.profile;

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RevealOnScroll(
          child: Text(
            "Have a project in mind or just want to say hi? "
            "My inbox is always open — I'll get back to you as soon as I can.",
            style: context.textStyles.body,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        RevealOnScroll(
          child: ContactInfoTile(
            icon: Icons.mail_outline_rounded,
            label: 'Email',
            value: profile.email,
            onTap: () => UrlHelper.sendEmail(to: profile.email),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        RevealOnScroll(
          child: ContactInfoTile(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: profile.location,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        RevealOnScroll(
          child: Wrap(
            spacing: AppSpacing.sm + 4,
            children: [
              for (final social in PortfolioData.socials)
                SocialIconButton(social: social),
            ],
          ),
        ),
      ],
    );

    final form = RevealOnScroll(
      child: GlassCard(
        padding: EdgeInsets.all(
          context.responsive<double>(
              mobile: AppSpacing.lg, desktop: AppSpacing.xl),
        ),
        child: const ContactForm(),
      ),
    );

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: 5,
            eyebrow: 'Contact',
            title: "Let's build something together",
          ),
          if (context.isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 4, child: info),
                const SizedBox(width: AppSpacing.xxxl),
                Expanded(flex: 6, child: form),
              ],
            )
          else ...[
            info,
            const SizedBox(height: AppSpacing.xxl),
            form,
          ],
        ],
      ),
    );
  }
}
