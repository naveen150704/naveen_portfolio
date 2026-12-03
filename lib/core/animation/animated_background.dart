import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Premium Crimson Neon Background with Realistic Lighting & Floating Digital Symbols:
/// - Deep Black (#0B0B0B) base.
/// - Pulsing crimson neon light orbs (#8B0D1A, #E61935).
/// - Edge light reflections & soft crimson bloom.
/// - Floating geometric circuit symbols, rings, digital nodes, and floating dots in off-white (#F5F2ED) & crimson.
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final ScrollController? scrollController;

  const AnimatedBackground({
    super.key,
    required this.child,
    this.scrollController,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _driftController;

  @override
  void initState() {
    super.initState();
    // Continuous 25-second atmospheric drift & subtle pulse
    _driftController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _driftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // 1. Pure Deep Black Base (#0B0B0B)
        Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.blackBase,
        ),

        // 2. Realistic Crimson Neon Light Sources & Atmospheric Orbs
        AnimatedBuilder(
          animation: Listenable.merge([
            _driftController,
            if (widget.scrollController != null) widget.scrollController!,
          ]),
          builder: (context, child) {
            final double t = _driftController.value;
            final double scrollOffset = widget.scrollController != null &&
                    widget.scrollController!.hasClients
                ? widget.scrollController!.offset
                : 0.0;

            // Orb 1: Primary Crimson Neon Orb Top-Right
            final double orb1X = size.width * 0.82 + math.sin(t * math.pi * 2) * 60;
            final double orb1Y = (size.height * 0.18 - scrollOffset * 0.15) +
                math.cos(t * math.pi * 2) * 50;

            // Orb 2: Deep Crimson Bloom Bottom-Left
            final double orb2X = size.width * 0.18 - math.cos(t * math.pi * 2) * 80;
            final double orb2Y = (size.height * 0.75 - scrollOffset * 0.2) +
                math.sin(t * math.pi * 2) * 60;

            // Orb 3: Center Ambient Pulse
            final double pulseOpacity = 0.12 + math.sin(t * math.pi * 2) * 0.06;

            return Stack(
              children: [
                // Primary Crimson Neon Light Orb
                Positioned(
                  left: orb1X - 300,
                  top: orb1Y - 300,
                  child: IgnorePointer(
                    child: Container(
                      width: 600,
                      height: 600,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.crimsonNeon.withValues(alpha: 0.22),
                            AppColors.crimson.withValues(alpha: 0.08),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // Deep Crimson Bloom
                Positioned(
                  left: orb2X - 350,
                  top: orb2Y - 350,
                  child: IgnorePointer(
                    child: Container(
                      width: 700,
                      height: 700,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.crimson.withValues(alpha: 0.20),
                            AppColors.crimsonDark.withValues(alpha: 0.06),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // Top-Right Corner Neon Light Strip Highlight
                Positioned(
                  right: -100,
                  top: -100,
                  child: IgnorePointer(
                    child: Container(
                      width: 400,
                      height: 400,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.crimsonNeon.withValues(alpha: pulseOpacity),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),

        // 3. Floating Animated Technology Symbols & Digital Circuit Nodes
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _driftController,
              builder: (context, child) {
                return CustomPaint(
                  painter: _TechSymbolsPainter(
                    progress: _driftController.value,
                    scrollOffset: widget.scrollController != null &&
                            widget.scrollController!.hasClients
                        ? widget.scrollController!.offset
                        : 0.0,
                  ),
                );
              },
            ),
          ),
        ),

        // 4. Main Foreground Application Content
        widget.child,
      ],
    );
  }
}

/// CustomPainter that renders floating geometric circuit rings, digital nodes,
/// thin connecting lines, and subtle particles in crimson & off-white.
class _TechSymbolsPainter extends CustomPainter {
  final double progress;
  final double scrollOffset;

  _TechSymbolsPainter({
    required this.progress,
    required this.scrollOffset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint crimsonLinePaint = Paint()
      ..color = AppColors.crimsonNeon.withValues(alpha: 0.14)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final Paint offWhiteDotPaint = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    final Paint crimsonFillPaint = Paint()
      ..color = AppColors.crimson.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    final double rotation = progress * math.pi * 2;

    // Geometric Circuit Ring 1 (Top Left)
    final Offset center1 = Offset(size.width * 0.12, size.height * 0.25 - scrollOffset * 0.08);
    canvas.save();
    canvas.translate(center1.dx, center1.dy);
    canvas.rotate(rotation * 0.5);
    canvas.drawCircle(Offset.zero, 36, crimsonLinePaint);
    canvas.drawRect(
      Rect.fromCenter(center: Offset.zero, width: 24, height: 24),
      crimsonLinePaint,
    );
    canvas.restore();

    // Geometric Circuit Ring 2 (Center Right)
    final Offset center2 = Offset(size.width * 0.88, size.height * 0.65 - scrollOffset * 0.12);
    canvas.save();
    canvas.translate(center2.dx, center2.dy);
    canvas.rotate(-rotation * 0.4);
    canvas.drawCircle(Offset.zero, 50, crimsonLinePaint);
    canvas.drawCircle(Offset.zero, 28, crimsonLinePaint);
    canvas.restore();

    // Thin Connecting Nodes & Lines
    final Path path = Path();
    final double nodeY = size.height * 0.45 - scrollOffset * 0.05;
    path.moveTo(size.width * 0.05, nodeY);
    path.lineTo(size.width * 0.18, nodeY);
    path.lineTo(size.width * 0.22, nodeY + 30);
    canvas.drawPath(path, crimsonLinePaint);

    canvas.drawCircle(Offset(size.width * 0.05, nodeY), 4, crimsonFillPaint);
    canvas.drawCircle(Offset(size.width * 0.18, nodeY), 3, offWhiteDotPaint);
    canvas.drawCircle(Offset(size.width * 0.22, nodeY + 30), 4, crimsonFillPaint);

    // Floating Particles / Dots Across Screen
    for (int i = 0; i < 12; i++) {
      final double dx = (size.width * ((i * 0.17 + progress * 0.1) % 1.0));
      final double dy = (size.height * ((i * 0.23 + progress * 0.05) % 1.0)) - (scrollOffset * 0.04);
      final double dotRadius = (i % 2 == 0) ? 2.5 : 1.5;
      canvas.drawCircle(
        Offset(dx, dy),
        dotRadius,
        (i % 3 == 0) ? crimsonFillPaint : offWhiteDotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TechSymbolsPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.scrollOffset != scrollOffset;
  }
}
