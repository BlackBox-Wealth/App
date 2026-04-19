import 'package:flutter/material.dart';

/// Design constants for floating navigation bar
/// Centralizes all magic numbers and styling values
class FloatingNavbarConstants {
  // ==================== SIZING ====================
  /// Height of the navbar container
  static const double navbarHeight = 70.0;

  /// Horizontal margin from screen edges
  static const double horizontalMargin = 16.0;

  /// Bottom margin from screen edge
  static const double bottomMargin = 16.0;

  /// Horizontal padding inside navbar
  static const double horizontalPadding = 20.0;

  /// Vertical padding inside navbar
  static const double verticalPadding = 10.0;

  /// Border radius for pill-shaped navbar
  static const double borderRadius = 30.0;

  /// Icon size for navigation items
  static const double iconSize = 24.0;

  /// Center FAB button diameter
  static const double fabSize = 64.0;

  /// Center FAB icon size
  static const double fabIconSize = 28.0;

  /// Active indicator dot diameter
  static const double indicatorDotSize = 6.0;

  /// Distance between icon and indicator dot
  static const double indicatorSpacing = 6.0;

  // ==================== ANIMATIONS ====================
  /// Duration for color animations
  static const Duration colorAnimationDuration = Duration(milliseconds: 300);

  /// Duration for dot indicator fade animation
  static const Duration indicatorAnimationDuration =
      Duration(milliseconds: 250);

  /// Duration for scale tap animation
  static const Duration tapScaleAnimationDuration = Duration(milliseconds: 150);

  /// Duration for scale reset animation
  static const Duration tapScaleResetDuration = Duration(milliseconds: 100);

  // ==================== SHADOWS & EFFECTS ====================
  /// Blur radius for shadow effect
  static const double shadowBlurRadius = 16.0;

  /// Shadow offset Y value
  static const double shadowOffsetY = 8.0;

  /// Shadow opacity/alpha
  static const double shadowOpacity = 0.12;

  /// Background blur effect sigma
  static const double backgroundBlurSigma = 8.0;

  /// Background blur opacity with transparency
  static const double backgroundBlurOpacity = 0.15;

  // ==================== COLORS ====================
  /// Navbar background color (light theme)
  static const Color navbarBackground = Color(0xFFFFFFFF);

  /// Navbar background color (dark theme)
  static const Color navbarBackgroundDark = Color(0xFF1A1F2B);

  /// Inactive icon color
  static const Color inactiveIconColor = Color(0xFF9CA3AF); // grey500

  /// Overlay shadow when blur is applied
  static const Color blurOverlay = Color(0xFF000000);

  // ==================== SPACING ====================
  /// Space between navigation items
  static const double itemSpacing = 20.0;

  /// Space reserved for center FAB
  static const double centerFabSpace = 80.0;

  // ==================== SCALE VALUES ====================
  /// Scale value when item is tapped (press effect)
  static const double tapScaleIn = 0.92;

  /// Normal scale value
  static const double normalScale = 1.0;
}
