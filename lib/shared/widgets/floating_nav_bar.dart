import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'nav_item.dart';
import 'center_fab.dart';
import 'floating_navbar_constants.dart';

/// Data model for floating navbar navigation items
class FloatingNavItem {
  final String label;
  final IconData icon;
  final String route;
  final int index;

  const FloatingNavItem({
    required this.label,
    required this.icon,
    required this.route,
    required this.index,
  });
}

/// Premium floating bottom navigation bar with center-docked FAB
///
/// Features:
/// - Rounded pill-shaped background
/// - Floating effect (not edge-to-edge)
/// - Soft shadow with blur effect
/// - Center circular button (FAB-style)
/// - Icons on left and right sides
/// - Active state indicator (dot under icon)
/// - Smooth animations
/// - Responsive design
/// - Complete customization via constants
///
/// Layout:
/// ```
/// [ icon | icon ]   (center circular button)   [ icon | icon ]
/// ```
class FloatingNavBar extends ConsumerWidget {
  /// List of navigation items (left side)
  final List<FloatingNavItem> leftItems;

  /// List of navigation items (right side)
  final List<FloatingNavItem> rightItems;

  /// Center FAB icon
  final IconData centerIcon;

  /// Callback when center FAB is tapped
  final VoidCallback? onCenterFabPressed;

  /// Current active route path
  final String currentRoute;

  /// Primary color (active state)
  final Color? primaryColor;

  /// Inactive icon color
  final Color? inactiveColor;

  /// Navbar background color
  final Color? backgroundColor;

  const FloatingNavBar({
    required this.leftItems,
    required this.rightItems,
    required this.centerIcon,
    required this.currentRoute,
    this.onCenterFabPressed,
    this.primaryColor,
    this.inactiveColor,
    this.backgroundColor,
  });

  /// Determine if a route is active
  bool _isRouteActive(String route) {
    // Direct route match
    if (currentRoute == route) return true;
    // Nested route match (e.g., /accounts/transactions matches /accounts)
    if (currentRoute.startsWith('$route/')) return true;
    return false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final effectivePrimaryColor = primaryColor ?? AppTheme.primaryColor;
    final effectiveInactiveColor =
        inactiveColor ?? FloatingNavbarConstants.inactiveIconColor;
    final effectiveBackgroundColor =
        backgroundColor ?? FloatingNavbarConstants.navbarBackground;

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // ==================== BLURRED BACKGROUND OVERLAY ====================
        // Positioned off-screen to cover safe area behind navbar
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  effectiveBackgroundColor.withValues(alpha: 0.8),
                  effectiveBackgroundColor,
                ],
              ),
            ),
          ),
        ),

        // ==================== FLOATING NAVBAR CONTAINER ====================
        Positioned(
          bottom: FloatingNavbarConstants.bottomMargin,
          left: FloatingNavbarConstants.horizontalMargin,
          right: FloatingNavbarConstants.horizontalMargin,
          child: Container(
            height: FloatingNavbarConstants.navbarHeight,
            decoration: BoxDecoration(
              color: effectiveBackgroundColor,
              borderRadius: BorderRadius.circular(
                FloatingNavbarConstants.borderRadius,
              ),
              boxShadow: [
                // Main shadow
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: FloatingNavbarConstants.shadowOpacity,
                  ),
                  blurRadius: FloatingNavbarConstants.shadowBlurRadius,
                  offset: const Offset(
                    0,
                    FloatingNavbarConstants.shadowOffsetY,
                  ),
                ),
                // Subtle inner shadow for depth
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.5),
                  blurRadius: 12,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FloatingNavbarConstants.horizontalPadding,
                vertical: FloatingNavbarConstants.verticalPadding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ==================== LEFT ITEMS ====================
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: leftItems
                          .map(
                            (item) => Expanded(
                              child: Center(
                                child: NavItem(
                                  label: item.label,
                                  icon: item.icon,
                                  isActive: _isRouteActive(item.route),
                                  activeColor: effectivePrimaryColor,
                                  inactiveColor: effectiveInactiveColor,
                                  onTap: () {
                                    context.go(item.route);
                                  },
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),

                  // ==================== CENTER SPACER ====================
                  SizedBox(
                    width: FloatingNavbarConstants.centerFabSpace,
                  ),

                  // ==================== RIGHT ITEMS ====================
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: rightItems
                          .map(
                            (item) => Expanded(
                              child: Center(
                                child: NavItem(
                                  label: item.label,
                                  icon: item.icon,
                                  isActive: _isRouteActive(item.route),
                                  activeColor: effectivePrimaryColor,
                                  inactiveColor: effectiveInactiveColor,
                                  onTap: () {
                                    context.go(item.route);
                                  },
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ==================== CENTER FLOATING FAB BUTTON ====================
        // Positioned above navbar using bottom offset
        Positioned(
          bottom: FloatingNavbarConstants.bottomMargin +
              (FloatingNavbarConstants.navbarHeight / 2) -
              (FloatingNavbarConstants.fabSize / 2),
          left: 0,
          right: 0,
          child: CenterFab(
            icon: centerIcon,
            backgroundColor: effectivePrimaryColor,
            iconColor: Colors.white,
            onPressed: onCenterFabPressed ?? () {},
            tooltip: 'Quick Actions',
          ),
        ),
      ],
    );
  }
}
