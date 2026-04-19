import 'package:flutter/material.dart';

/// Unified Design System Constants
/// This file provides all design tokens for consistent UI/UX across the app
class DesignSystem {
  // ==================== TYPOGRAPHY ====================
  /// Heading 1 - Page/Screen titles
  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.5,
  );

  /// Heading 2 - Section titles
  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    height: 1.3,
    letterSpacing: -0.3,
  );

  /// Heading 3 - Card/Item titles
  static const TextStyle heading3 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    height: 1.4,
  );

  /// Subtitle - Secondary headings
  static const TextStyle subtitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  /// Body Large - Default text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  /// Body Medium - Secondary text
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  /// Body Small - Caption/helper text
  static const TextStyle bodySmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: Color(0xFF6B7280), // grey600
  );

  /// Caption - Very small text (timestamps, hints)
  static const TextStyle caption = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.normal,
    height: 1.4,
    color: Color(0xFF9CA3AF), // grey500
  );

  /// Button Text
  static const TextStyle buttonText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // ==================== SPACING ====================
  /// Extra small spacing (2px)
  static const double spacing2 = 2;

  /// Small spacing (4px)
  static const double spacing4 = 4;

  /// Base spacing (8px)
  static const double spacing8 = 8;

  /// Medium spacing (12px)
  static const double spacing12 = 12;

  /// Standard spacing (16px) - Most common
  static const double spacing16 = 16;

  /// Large spacing (20px)
  static const double spacing20 = 20;

  /// Extra large spacing (24px)
  static const double spacing24 = 24;

  /// Header spacing (32px)
  static const double spacing32 = 32;

  /// Section spacing (40px)
  static const double spacing40 = 40;

  /// Page spacing (48px)
  static const double spacing48 = 48;

  // ==================== BORDER RADIUS ====================
  /// Small radius (4px) - Small buttons, badges
  static const double radiusSmall = 4;

  /// Medium radius (8px) - Cards, inputs, standard elements
  static const double radiusMedium = 8;

  /// Large radius (12px) - Large cards, modals
  static const double radiusLarge = 12;

  /// Full radius - Circles
  static const double radiusFull = 999;

  // ==================== SHADOWS ====================
  /// No shadow
  static const List<BoxShadow> shadowNone = [];

  /// Subtle shadow (small elevation)
  static const List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  /// Medium shadow
  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  /// Large shadow
  static const List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: Color(0x25000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  // ==================== BUTTON SIZES ====================
  /// Large button height (48px)
  static const double buttonHeightLarge = 48;

  /// Medium button height (40px)
  static const double buttonHeightMedium = 40;

  /// Small button height (32px)
  static const double buttonHeightSmall = 32;

  // ==================== ICON SIZES ====================
  /// Small icon (16px)
  static const double iconSmall = 16;

  /// Medium icon (24px)
  static const double iconMedium = 24;

  /// Large icon (32px)
  static const double iconLarge = 32;

  /// Extra large icon (48px)
  static const double iconExtraLarge = 48;

  // ==================== COMMON PADDING/MARGINS ====================
  /// Page-level padding
  static const EdgeInsets pagePadding = EdgeInsets.all(spacing16);

  /// Card padding
  static const EdgeInsets cardPadding = EdgeInsets.all(spacing12);

  /// Section padding (with vertical emphasis)
  static const EdgeInsets sectionPadding = EdgeInsets.symmetric(
    horizontal: spacing16,
    vertical: spacing12,
  );

  /// Content padding
  static const EdgeInsets contentPadding = EdgeInsets.all(spacing12);

  /// Button padding
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(
    horizontal: spacing16,
    vertical: spacing12,
  );

  // ==================== DIVIDER ====================
  /// Standard divider height
  static const double dividerHeight = 1;

  /// Standard divider color
  static const Color dividerColor = Color(0xFFF3F4F6);

  // ==================== ANIMATION DURATIONS ====================
  /// Fast animation (150ms)
  static const Duration animationFast = Duration(milliseconds: 150);

  /// Standard animation (300ms)
  static const Duration animationStandard = Duration(milliseconds: 300);

  /// Slow animation (500ms)
  static const Duration animationSlow = Duration(milliseconds: 500);

  // ==================== BORDER STYLE ====================
  /// Thin border
  static const double borderThin = 0.5;

  /// Standard border
  static const double borderStandard = 1;

  /// Thick border
  static const double borderThick = 2;
}
