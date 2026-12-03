import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Animation style mode for ScrollReveal
enum ScrollRevealMode {
  fadeSlide,
  scaleUp,
  slideHorizontal,
}

/// Reusable ScrollReveal widget fine-tuned with `Curves.easeOutQuart`
/// for cinematic entrance transitions where text and elements emerge
/// gracefully from the dark atmospheric background.
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final ScrollRevealMode mode;
  final Duration duration;
  final Duration delay;
  final double initialOffset;
  final String? keyName;

  const ScrollReveal({
    super.key,
    required this.child,
    this.mode = ScrollRevealMode.fadeSlide,
    this.duration = const Duration(milliseconds: 750),
    this.delay = Duration.zero,
    this.initialOffset = 0.10,
    this.keyName,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;
  late Animation<double> _scale;

  bool _hasRevealed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    );

    _slide = Tween<Offset>(
      begin: widget.mode == ScrollRevealMode.slideHorizontal
          ? Offset(-widget.initialOffset, 0)
          : Offset(0, widget.initialOffset),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    ));

    _scale = Tween<double>(
      begin: widget.mode == ScrollRevealMode.scaleUp ? 0.94 : 1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    ));
  }

  void _triggerReveal() {
    if (_hasRevealed) return;

    if (widget.delay == Duration.zero) {
      if (mounted) {
        setState(() => _hasRevealed = true);
        _controller.forward();
      }
    } else {
      Future.delayed(widget.delay, () {
        if (mounted && !_hasRevealed) {
          setState(() => _hasRevealed = true);
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Key detectorKey = Key(widget.keyName ?? 'scroll_reveal_${identityHashCode(this)}');

    return VisibilityDetector(
      key: detectorKey,
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.10 && !_hasRevealed) {
          _triggerReveal();
        }
      },
      child: FadeTransition(
        opacity: _opacity,
        child: ScaleTransition(
          scale: _scale,
          child: SlideTransition(
            position: _slide,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
