import 'package:flutter/widgets.dart';

/// Calls [onRevealed] once, the first time the widget scrolls into view.
mixin ScrollRevealMixin<T extends StatefulWidget> on State<T> {
  ScrollPosition? _position;
  bool _isRevealed = false;

  /// Fraction of the viewport height at which the widget counts as visible.
  double get revealThreshold => 0.92;

  void onRevealed();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_checkVisibility);
      _position = position;
      _position?.addListener(_checkVisibility);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (_isRevealed || !mounted) return;

    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;

    final top = box.localToGlobal(Offset.zero).dy;
    final viewportHeight = MediaQuery.sizeOf(context).height;

    if (top < viewportHeight * revealThreshold) {
      _isRevealed = true;
      _position?.removeListener(_checkVisibility);
      onRevealed();
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_checkVisibility);
    super.dispose();
  }
}
