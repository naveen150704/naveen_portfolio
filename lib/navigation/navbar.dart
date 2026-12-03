import 'dart:ui';
import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_typography.dart';
import '../core/responsive/responsive_breakpoints.dart';
import 'nav_item.dart';

/// Floating Glassmorphism Navigation Bar with Crimson Spotlight & Active Indicators.
class Navbar extends StatefulWidget {
  final List<NavItem> navItems;
  final int activeIndex;
  final Function(int index) onNavItemTap;
  final VoidCallback onMobileMenuTap;
  final bool isScrolled;
  final double scrollProgress;

  const Navbar({
    super.key,
    required this.navItems,
    required this.activeIndex,
    required this.onNavItemTap,
    required this.onMobileMenuTap,
    this.isScrolled = false,
    this.scrollProgress = 0.0,
  });

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  Offset _spotlightPos = Offset.zero;
  bool _isHoveringSpotlight = false;

  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);

    return Align(
      alignment: Alignment.topCenter,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 24.0 : 16.0,
            vertical: 12.0,
          ),
          child: isDesktop || isTablet
              ? _buildDesktopSpotlightNav(context)
              : _buildMobileGlassNav(context),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // DESKTOP / TABLET: FLOATING GLASS SPOTLIGHT PILL NAVIGATION BAR
  // ---------------------------------------------------------------------------
  Widget _buildDesktopSpotlightNav(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);

    return MouseRegion(
      onEnter: (event) {
        setState(() {
          _isHoveringSpotlight = true;
          _spotlightPos = event.localPosition;
        });
      },
      onExit: (_) {
        setState(() {
          _isHoveringSpotlight = false;
          _hoveredIndex = null;
        });
      },
      onHover: (event) {
        setState(() {
          _spotlightPos = event.localPosition;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        height: 64,
        constraints: BoxConstraints(maxWidth: isDesktop ? 960 : 760),
        decoration: BoxDecoration(
          color: const Color(0xCC0B0B0B), // Translucent dark glass
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
            color: _isHoveringSpotlight
                ? AppColors.borderFocus.withValues(alpha: 0.8)
                : const Color(0x26FFFFFF),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: AppColors.crimson.withValues(
                alpha: _isHoveringSpotlight ? 0.35 : 0.12,
              ),
              blurRadius: 28,
              spreadRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(36),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Stack(
              children: [
                // 1. Cursor-Following Crimson Radial Spotlight Layer
                if (_isHoveringSpotlight)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 80),
                    curve: Curves.easeOutQuad,
                    left: _spotlightPos.dx - 110,
                    top: _spotlightPos.dy - 110,
                    child: IgnorePointer(
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            center: Alignment.center,
                            radius: 0.5,
                            colors: [
                              AppColors.crimsonNeon.withValues(alpha: 0.35),
                              AppColors.crimson.withValues(alpha: 0.15),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.45, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),

                // 2. Main Row Layout: Brand Logo & Nav Items
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Brand Logo
                      _buildLogo(context),

                      // Nav Items List
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(widget.navItems.length, (index) {
                          final item = widget.navItems[index];
                          final isActive = widget.activeIndex == index;
                          final isHovered = _hoveredIndex == index;

                          return MouseRegion(
                            onEnter: (_) => setState(() => _hoveredIndex = index),
                            onExit: (_) => setState(() => _hoveredIndex = null),
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () => widget.onNavItemTap(index),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeOutCubic,
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                padding: EdgeInsets.symmetric(
                                  horizontal: isDesktop ? 14 : 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isHovered
                                      ? AppColors.crimsonNeon.withValues(alpha: 0.20)
                                      : (isActive
                                          ? AppColors.crimson.withValues(alpha: 0.25)
                                          : Colors.transparent),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isHovered || isActive
                                        ? AppColors.crimsonNeon.withValues(alpha: 0.5)
                                        : Colors.transparent,
                                    width: 1,
                                  ),
                                ),
                                child: AnimatedScale(
                                  scale: isHovered ? 1.05 : 1.0,
                                  duration: const Duration(milliseconds: 200),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        item.title,
                                        style: TextStyle(
                                          fontFamily: AppTypography.fontFamily,
                                          fontSize: isDesktop ? 12 : 11,
                                          fontWeight: isActive || isHovered
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          letterSpacing: 1.2,
                                          color: isActive || isHovered
                                              ? AppColors.textPrimary
                                              : AppColors.textMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      // Active Glowing Indicator Dot
                                      AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 200),
                                        width: isActive ? 5 : 0,
                                        height: isActive ? 5 : 0,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.crimsonNeon,
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.crimsonNeon,
                                              blurRadius: 6,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),

                      // Right CTA Button
                      _buildContactButton(context),
                    ],
                  ),
                ),

                // 3. Scroll Progress Bar along Bottom Edge
                Positioned(
                  left: 0,
                  bottom: 0,
                  height: 2,
                  width: (isDesktop ? 960 : 760) *
                      widget.scrollProgress.clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.crimsonNeon.withValues(alpha: 0.8),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // MOBILE: COMPACT TOUCH-FRIENDLY FLOATING GLASS NAVIGATION BAR
  // ---------------------------------------------------------------------------
  Widget _buildMobileGlassNav(BuildContext context) {
    final activeItem = widget.activeIndex < widget.navItems.length
        ? widget.navItems[widget.activeIndex]
        : widget.navItems[0];

    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xCC0B0B0B),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColors.borderFocus.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: AppColors.crimsonNeon.withValues(alpha: 0.2),
            blurRadius: 20,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Brand Logo
                _buildLogo(context),

                // Active Section Pill Badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.crimson.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.crimsonNeon.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.crimsonNeon,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        activeItem.title,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Mobile Menu Toggle Glass Button
                IconButton(
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppColors.textPrimary,
                    size: 24,
                  ),
                  onPressed: widget.onMobileMenuTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HELPER WIDGETS
  // ---------------------------------------------------------------------------
  Widget _buildLogo(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onNavItemTap(0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.crimsonNeon.withValues(alpha: 0.4),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'NK',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'NAVEEN',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              '.',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.crimsonNeon,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactButton(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onNavItemTap(widget.navItems.length - 1),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.crimsonNeon.withValues(alpha: 0.4),
                blurRadius: 12,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            'LETS TALK',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
