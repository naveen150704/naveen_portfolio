import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_constants.dart';
import '../core/constants/app_typography.dart';
import 'nav_item.dart';

/// Fullscreen overlay drawer for mobile and tablet screens using the Crimson Neon Theme & SURGENA font.
class MobileDrawer extends StatelessWidget {
  final List<NavItem> navItems;
  final int activeIndex;
  final Function(int index) onNavItemTap;
  final VoidCallback onClose;

  const MobileDrawer({
    super.key,
    required this.navItems,
    required this.activeIndex,
    required this.onNavItemTap,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          // Blurred backdrop
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              color: AppColors.blackBase.withValues(alpha: 0.94),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Logo & Close Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'NAVEEN.',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: AppColors.textPrimary,
                          size: 32,
                        ),
                        onPressed: onClose,
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),

                  // Nav Links
                  Expanded(
                    child: ListView.separated(
                      itemCount: navItems.length,
                      separatorBuilder: (c, i) => const SizedBox(height: 24),
                      itemBuilder: (context, index) {
                        final item = navItems[index];
                        final isActive = activeIndex == item.index;

                        return GestureDetector(
                          onTap: () {
                            onClose();
                            onNavItemTap(item.index);
                          },
                          child: Row(
                            children: [
                              Text(
                                '0${index + 1}',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 14,
                                  color: isActive
                                      ? AppColors.crimsonNeon
                                      : AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                item.title,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                  color: isActive
                                      ? AppColors.crimsonNeon
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Footer Info & CTA
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(color: AppColors.borderLight),
                      const SizedBox(height: 16),
                      Text(
                        'GET IN TOUCH',
                        style: AppTypography.badgeText(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppConstants.emailAddress,
                        style: AppTypography.bodyMedium(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
