import 'package:flutter/material.dart';
import 'floating_navbar_constants.dart';

/// A single navigation item in the floating navbar
///
/// Features:
/// - Smooth color animation for active/inactive states
/// - Animated dot indicator below active icon
/// - Scale animation on tap
/// - No hardcoded values (uses FloatingNavbarConstants)
class NavItem extends StatefulWidget {
  /// Label/text displayed below the icon
  final String label;

  /// Icon data to display
  final IconData icon;

  /// Whether this item is currently active
  final bool isActive;

  /// Callback when item is tapped
  final VoidCallback onTap;

  /// Active color (usually primary)
  final Color activeColor;

  /// Inactive color (usually grey)
  final Color inactiveColor;

  const NavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
    required this.activeColor,
    this.inactiveColor = FloatingNavbarConstants.inactiveIconColor,
  });

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: FloatingNavbarConstants.tapScaleAnimationDuration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: FloatingNavbarConstants.normalScale,
      end: FloatingNavbarConstants.tapScaleIn,
    ).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  /// Handle tap with scale animation
  void _handleTap() {
    // Scale down
    _scaleController.forward().then((_) {
      // Scale back up
      _scaleController.reverse(
        from: FloatingNavbarConstants.tapScaleIn,
      );
    });
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with smooth color transition
            AnimatedContainer(
              duration: FloatingNavbarConstants.colorAnimationDuration,
              curve: Curves.easeInOut,
              child: Icon(
                widget.icon,
                size: FloatingNavbarConstants.iconSize,
                color:
                    widget.isActive ? widget.activeColor : widget.inactiveColor,
              ),
            ),

            // Spacing between icon and indicator
            SizedBox(
              height: FloatingNavbarConstants.indicatorSpacing,
            ),

            // Active indicator dot
            _buildIndicatorDot(),
          ],
        ),
      ),
    );
  }

  /// Animated indicator dot below active icon
  Widget _buildIndicatorDot() {
    return AnimatedScale(
      scale: widget.isActive ? 1.0 : 0.0,
      duration: FloatingNavbarConstants.indicatorAnimationDuration,
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: widget.isActive ? 1.0 : 0.0,
        duration: FloatingNavbarConstants.indicatorAnimationDuration,
        curve: Curves.easeInOut,
        child: Container(
          width: FloatingNavbarConstants.indicatorDotSize,
          height: FloatingNavbarConstants.indicatorDotSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.activeColor,
          ),
        ),
      ),
    );
  }
}
