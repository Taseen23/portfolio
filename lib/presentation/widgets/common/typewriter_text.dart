import 'dart:async';

import 'package:flutter/material.dart';
import '../../../core/theme/app_palette.dart';

/// Types and deletes each word in [words] in a loop, with a blinking caret.
class TypewriterText extends StatefulWidget {
  const TypewriterText({
    super.key,
    required this.words,
    this.style,
    this.typingSpeed = const Duration(milliseconds: 80),
    this.deletingSpeed = const Duration(milliseconds: 40),
    this.pause = const Duration(milliseconds: 1600),
  });

  final List<String> words;
  final TextStyle? style;
  final Duration typingSpeed;
  final Duration deletingSpeed;
  final Duration pause;

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _caret = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..repeat(reverse: true);

  Timer? _timer;
  int _wordIndex = 0;
  int _charCount = 0;
  bool _isDeleting = false;

  String get _currentWord => widget.words[_wordIndex];

  @override
  void initState() {
    super.initState();
    if (widget.words.isNotEmpty) _tick();
  }

  void _tick() {
    final Duration delay;

    if (!_isDeleting && _charCount == _currentWord.length) {
      _isDeleting = true;
      delay = widget.pause;
    } else if (_isDeleting && _charCount == 0) {
      _isDeleting = false;
      _wordIndex = (_wordIndex + 1) % widget.words.length;
      delay = widget.typingSpeed;
    } else {
      setState(() => _charCount += _isDeleting ? -1 : 1);
      delay = _isDeleting ? widget.deletingSpeed : widget.typingSpeed;
    }

    _timer = Timer(delay, () {
      if (mounted) _tick();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _caret.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.words.isEmpty) return const SizedBox.shrink();

    return Text.rich(
      TextSpan(
        style: widget.style,
        children: [
          TextSpan(text: _currentWord.substring(0, _charCount)),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: FadeTransition(
              opacity: _caret,
              child: Container(
                width: 3,
                height: (widget.style?.fontSize ?? 20) * 1.1,
                margin: const EdgeInsets.only(left: 4),
                color: context.colors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
