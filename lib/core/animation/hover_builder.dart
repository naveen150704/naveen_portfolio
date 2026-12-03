import 'package:flutter/material.dart';

/// Interactive builder widget that exposes hover state and scales smoothly.
class HoverBuilder extends StatefulWidget {
  final Widget Function(BuildContext context, bool isHovered) builder;
  final double scaleAmount;
  final Duration duration;
  final Curve curve;

  const HoverBuilder({
    super.key,
    required this.builder,
    this.scaleAmount = 1.04,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<HoverBuilder> createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _isHovered ? widget.scaleAmount : 1.0,
        duration: widget.duration,
        curve: widget.curve,
        child: widget.builder(context, _isHovered),
      ),
    );
  }
}
