import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/utils/url_helper.dart';
import '../../../data/models/social_link.dart';
import 'hover_builder.dart';
import '../../../core/theme/app_palette.dart';

/// Circular social link with hover lift and glow.
class SocialIconButton extends StatelessWidget {
  const SocialIconButton({
    super.key,
    required this.social,
    this.size = 44,
  });

  final SocialLink social;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: social.name,
      child: Semantics(
        button: true,
        label: social.name,
        child: HoverBuilder(
          builder: (context, isHovered) {
            return GestureDetector(
              onTap: () => UrlHelper.open(social.url),
              child: AnimatedContainer(
                duration: AppDurations.fast,
                width: size,
                height: size,
                padding: EdgeInsets.all(size * 0.26),
                transform: Matrix4.translationValues(0, isHovered ? -4 : 0, 0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colors.surfaceLight,
                  border: Border.all(
                    color: isHovered
                        ? context.colors.primary
                        : context.colors.border,
                  ),
                  boxShadow: [
                    if (isHovered)
                      BoxShadow(
                        color: context.colors.primary.withValues(alpha: 0.35),
                        blurRadius: 18,
                      ),
                  ],
                ),
                // Social icons are monochrome; tint them for the theme.
                child: Image.asset(
                  social.icon,
                  color: isHovered
                      ? context.colors.primary
                      : context.colors.textPrimary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
