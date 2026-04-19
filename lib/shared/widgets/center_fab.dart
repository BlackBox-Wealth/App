import 'package:flutter/material.dart';
import 'floating_navbar_constants.dart';

/// Center-docked circular FAB button for the floating navbar
///
/// This button:
/// - Sits in the center of the navbar, overlapping it (docked effect)
/// - Larger than regular nav items (64x64 by default)
/// - Elevation and shadow for depth
/// - Smooth scale animation on tap
/// - Clean, premium appearance
class CenterFab extends StatefulWidget {
  /// Icon to display in the FAB
  final IconData icon;

  /// Callback when FAB is tapped
  final VoidCallback onPressed;

  /// Background color of the FAB
  final Color backgroundColor;

  /// Icon color inside the FAB
  final Color iconColor;

  /// Size of the FAB (diameter)
  final double size;

  /// Elevation/shadow effect
  final double elevation;

  /// Tooltip text on long press
  final String? tooltip;

  const CenterFab({
    required this.icon,
    required this.onPressed,
    required this.backgroundColor,
    required this.iconColor,
    this.size = FloatingNavbarConstants.fabSize,
    this.elevation = 12.0,
    this.tooltip,
  });

  @override
  State<CenterFab> createState() => _CenterFabState();
}

class _CenterFabState extends State<CenterFab> with TickerProviderStateMixin {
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
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GestureDetector(
          onTap: _handleTap,
          child: Tooltip(
            message: widget.tooltip ?? 'Quick Action',
            triggerMode: TooltipTriggerMode.longPress,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.backgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: widget.backgroundColor.withValues(alpha: 0.4),
                    blurRadius: FloatingNavbarConstants.shadowBlurRadius,
                    offset: const Offset(
                      0,
                      FloatingNavbarConstants.shadowOffsetY,
                    ),
                  ),
                  // Subtle top-left highlight for depth
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(-2, -2),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  widget.icon,
                  size: FloatingNavbarConstants.fabIconSize,
                  color: widget.iconColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
