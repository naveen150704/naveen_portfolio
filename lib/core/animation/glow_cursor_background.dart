import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Atmospheric background wrapper that tracks mouse cursor movements
/// and creates a subtle, elegant glowing crimson neon aura behind portfolio elements.
class GlowCursorBackground extends StatefulWidget {
  final Widget child;

  const GlowCursorBackground({
    super.key,
    required this.child,
  });

  @override
  State<GlowCursorBackground> createState() => _GlowCursorBackgroundState();
}

class _GlowCursorBackgroundState extends State<GlowCursorBackground> {
  Offset _pointerPosition = const Offset(400, 300);
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      onHover: (event) {
        setState(() {
          _pointerPosition = event.localPosition;
        });
      },
      child: Stack(
        children: [
          // Ambient Glow Spot 1 - Top Right Corner Crimson Light Bloom
          Positioned(
            top: -150,
            right: -150,
            child: IgnorePointer(
              child: Container(
                width: 600,
                height: 600,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.crimsonNeon.withValues(alpha: 0.16),
                      AppColors.crimson.withValues(alpha: 0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dynamic Cursor Glow Spot in Crimson Neon
          if (_isHovering)
            Positioned(
              left: _pointerPosition.dx - 300,
              top: _pointerPosition.dy - 300,
              child: IgnorePointer(
                child: Container(
                  width: 600,
                  height: 600,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.crimsonNeon.withValues(alpha: 0.15),
                        AppColors.crimson.withValues(alpha: 0.04),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Main Content Layer
          widget.child,
        ],
      ),
    );
  }
}
