import 'package:flutter/material.dart';

import 'scroll_reveal_mixin.dart';

/// Animates a number from 0 to [value] when it scrolls into view.
class CountUpText extends StatefulWidget {
  const CountUpText({
    super.key,
    required this.value,
    this.suffix = '',
    this.style,
    this.duration = const Duration(milliseconds: 1400),
  });

  final int value;
  final String suffix;
  final TextStyle? style;
  final Duration duration;

  @override
  State<CountUpText> createState() => _CountUpTextState();
}

class _CountUpTextState extends State<CountUpText>
    with SingleTickerProviderStateMixin, ScrollRevealMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  @override
  void onRevealed() => _controller.forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progress,
      builder: (context, _) {
        final current = (widget.value * _progress.value).round();
        return Text('$current${widget.suffix}', style: widget.style);
      },
    );
  }
}
