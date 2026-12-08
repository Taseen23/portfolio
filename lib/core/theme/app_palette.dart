import 'package:flutter/material.dart';

import 'app_text_styles.dart';

/// Theme-aware colour tokens. Read them with `context.colors`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceLight,
    required this.border,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.onPrimary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.success,
    required this.error,
    required this.shadow,
    required this.blobOpacity,
  });

  // Surfaces
  final Color background;
  final Color surface;
  final Color surfaceLight;
  final Color border;

  // Brand
  final Color primary;
  final Color secondary;
  final Color accent;

  /// Content colour on top of [primary] / [primaryGradient].
  final Color onPrimary;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  // Status
  final Color success;
  final Color error;

  // Effects
  final Color shadow;
  final double blobOpacity;

  LinearGradient get primaryGradient => LinearGradient(
        colors: [primary, secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  // ---------------------------------------------------------------------------
  // Palettes
  // ---------------------------------------------------------------------------

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0B0F1A),
    surface: Color(0xFF121829),
    surfaceLight: Color(0xFF1A2236),
    border: Color(0x1AFFFFFF),
    primary: Color(0xFFFFAF29),
    secondary: Color(0xFFFF6B4A),
    accent: Color(0xFF7C5CFF),
    onPrimary: Color(0xFF0B0F1A),
    textPrimary: Color(0xFFF1F2F6),
    textSecondary: Color(0xFF9AA3B5),
    textMuted: Color(0xFF6B7385),
    success: Color(0xFF2EE59D),
    error: Color(0xFFFF5A6E),
    shadow: Color(0x33000000),
    blobOpacity: 0.16,
  );

  static const AppPalette light = AppPalette(
    background: Color(0xFFF7F8FC),
    surface: Color(0xFFFFFFFF),
    surfaceLight: Color(0xFFEFF1F7),
    border: Color(0x14101828),
    primary: Color(0xFFE88A00),
    secondary: Color(0xFFF0553A),
    accent: Color(0xFF6B4EFF),
    onPrimary: Color(0xFF111827),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF4B5563),
    textMuted: Color(0xFF9CA3AF),
    success: Color(0xFF0F9F62),
    error: Color(0xFFE5484D),
    shadow: Color(0x1A1F2937),
    blobOpacity: 0.14,
  );

  // ---------------------------------------------------------------------------
  // ThemeExtension
  // ---------------------------------------------------------------------------

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceLight,
    Color? border,
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? onPrimary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? success,
    Color? error,
    Color? shadow,
    double? blobOpacity,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceLight: surfaceLight ?? this.surfaceLight,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      success: success ?? this.success,
      error: error ?? this.error,
      shadow: shadow ?? this.shadow,
      blobOpacity: blobOpacity ?? this.blobOpacity,
    );
  }

  /// Enables a smooth animated transition when the system theme changes.
  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;

    return AppPalette(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceLight: mix(surfaceLight, other.surfaceLight),
      border: mix(border, other.border),
      primary: mix(primary, other.primary),
      secondary: mix(secondary, other.secondary),
      accent: mix(accent, other.accent),
      onPrimary: mix(onPrimary, other.onPrimary),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textMuted: mix(textMuted, other.textMuted),
      success: mix(success, other.success),
      error: mix(error, other.error),
      shadow: mix(shadow, other.shadow),
      blobOpacity: blobOpacity + (other.blobOpacity - blobOpacity) * t,
    );
  }
}

/// `context.colors` and `context.textStyles` shortcuts.
extension AppThemeContext on BuildContext {
  AppPalette get colors =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;

  AppTextStyles get textStyles => AppTextStyles(colors);
}
