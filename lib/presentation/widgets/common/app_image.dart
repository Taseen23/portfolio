import 'package:flutter/material.dart';
import '../../../core/theme/app_palette.dart';

/// Shows an asset or a network image (any `http` path) with loading and
/// error fallbacks, so data can mix bundled and hosted images.
class AppImage extends StatelessWidget {
  const AppImage(
    this.source, {
    super.key,
    this.fit = BoxFit.cover,
    this.cacheWidth,
    this.semanticLabel,
  });

  final String source;
  final BoxFit fit;
  final int? cacheWidth;
  final String? semanticLabel;

  bool get _isNetwork => source.startsWith('http');

  @override
  Widget build(BuildContext context) {
    if (!_isNetwork) {
      return Image.asset(
        source,
        fit: fit,
        cacheWidth: cacheWidth,
        semanticLabel: semanticLabel,
        errorBuilder: (_, __, ___) => const _Fallback(),
      );
    }

    return Image.network(
      source,
      fit: fit,
      cacheWidth: cacheWidth,
      semanticLabel: semanticLabel,
      // On web, hosts without CORS headers are shown via an <img> element.
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (_, __, ___) => const _Fallback(),
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) return child;
        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 300),
          child: child,
        );
      },
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.surfaceLight,
      child: Center(
        child: Icon(Icons.image_outlined, color: context.colors.textMuted),
      ),
    );
  }
}
