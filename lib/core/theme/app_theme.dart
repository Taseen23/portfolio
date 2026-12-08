import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_sizes.dart';
import 'app_palette.dart';

/// Light and dark themes, both built from an [AppPalette].
abstract final class AppTheme {
  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);
  static ThemeData get light => _build(Brightness.light, AppPalette.light);

  static ThemeData _build(Brightness brightness, AppPalette colors) {
    final base = ThemeData(useMaterial3: true, brightness: brightness);

    return base.copyWith(
      extensions: [colors],
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.primary,
        brightness: brightness,
      ).copyWith(
        primary: colors.primary,
        secondary: colors.secondary,
        surface: colors.surface,
        error: colors.error,
        onPrimary: colors.onPrimary,
        onSurface: colors.textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
      dividerTheme: DividerThemeData(color: colors.border, thickness: 1),
      inputDecorationTheme: _inputDecorationTheme(colors),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.primary,
        selectionColor: colors.primary.withValues(alpha: 0.3),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.surfaceLight,
        contentTextStyle: GoogleFonts.inter(color: colors.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colors.surfaceLight,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: colors.border),
        ),
        textStyle: GoogleFonts.inter(color: colors.textPrimary, fontSize: 12),
      ),
    );
  }

  static InputDecorationTheme _inputDecorationTheme(AppPalette colors) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: color),
        );

    return InputDecorationTheme(
      filled: true,
      fillColor: colors.background.withValues(alpha: 0.6),
      contentPadding: const EdgeInsets.all(AppSpacing.md + 2),
      hintStyle: GoogleFonts.inter(color: colors.textMuted),
      labelStyle: GoogleFonts.inter(color: colors.textSecondary),
      floatingLabelStyle: GoogleFonts.inter(color: colors.primary),
      prefixIconColor: colors.textMuted,
      border: border(colors.border),
      enabledBorder: border(colors.border),
      focusedBorder: border(colors.primary),
      errorBorder: border(colors.error),
      focusedErrorBorder: border(colors.error),
    );
  }
}
