import 'package:flutter/material.dart';
import 'scroll_reveal.dart';

/// Staggered Text Reveal helper widget that accepts a list of widgets
/// (tag label, main heading, gradient text, body text, badges)
/// and animates them sequentially with natural delay steps.
class StaggeredTextReveal extends StatelessWidget {
  final List<Widget> children;
  final Duration initialDelay;
  final Duration stepDelay;
  final CrossAxisAlignment crossAxisAlignment;

  const StaggeredTextReveal({
    super.key,
    required this.children,
    this.initialDelay = Duration.zero,
    this.stepDelay = const Duration(milliseconds: 120),
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(children.length, (index) {
        final delay = Duration(
          milliseconds: initialDelay.inMilliseconds + (index * stepDelay.inMilliseconds),
        );
        return ScrollReveal(
          delay: delay,
          child: children[index],
        );
      }),
    );
  }
}
