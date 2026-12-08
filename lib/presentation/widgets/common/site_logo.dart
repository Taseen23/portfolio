import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/portfolio_data.dart';
import '../../../core/theme/app_palette.dart';

/// Brand mark: initials followed by an accent dot.
class SiteLogo extends StatelessWidget {
  const SiteLogo({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text.rich(
          TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: context.colors.textPrimary,
              letterSpacing: 1,
            ),
            children: [
              TextSpan(text: PortfolioData.profile.initials),
              TextSpan(
                text: '.',
                style: TextStyle(color: context.colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
