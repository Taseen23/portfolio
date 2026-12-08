import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_palette.dart';

/// Typography tokens coloured for the active palette.
/// Display text uses Poppins, body text uses Inter. Use `context.textStyles`.
class AppTextStyles {
  const AppTextStyles(this._colors);

  final AppPalette _colors;

  TextStyle get display => GoogleFonts.poppins(
        fontSize: 56,
        fontWeight: FontWeight.w700,
        height: 1.1,
        color: _colors.textPrimary,
      );

  TextStyle get headline => GoogleFonts.poppins(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: _colors.textPrimary,
      );

  TextStyle get title => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: _colors.textPrimary,
      );

  TextStyle get body => GoogleFonts.inter(
        fontSize: 16,
        height: 1.7,
        color: _colors.textSecondary,
      );

  TextStyle get bodySmall => GoogleFonts.inter(
        fontSize: 14,
        height: 1.6,
        color: _colors.textSecondary,
      );

  TextStyle get label => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.6,
        color: _colors.primary,
      );

  TextStyle get button => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      );
}
