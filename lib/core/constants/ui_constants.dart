import 'package:flutter/material.dart';

/// UI dimension and spacing constants for consistent design system
class UIConstants {
  // ==================== Spacing & Padding ====================
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;

  // ==================== Border Radius ====================
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 24.0;

  // ==================== Icon Sizes ====================
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXL = 48.0;
  static const double iconXXL = 64.0;

  // ==================== Button Heights ====================
  static const double buttonHeightSmall = 32.0;
  static const double buttonHeightMedium = 40.0;
  static const double buttonHeightLarge = 48.0;
  static const double buttonHeightXL = 56.0;

  // ==================== Card Heights ====================
  static const double cardHeightSmall = 80.0;
  static const double cardHeightMedium = 120.0;
  static const double cardHeightLarge = 160.0;

  // ==================== AppBar Height ====================
  static const double appBarHeight = 56.0;

  // ==================== Bottom Sheet Max Height ====================
  static const double bottomSheetMaxHeight = 0.9; // Percentage of screen

  // ==================== Input Field Heights ====================
  static const double inputFieldHeight = 48.0;
  static const double inputFieldHeightLarge = 56.0;

  // ==================== Divider Thickness ====================
  static const double dividerThickness = 1.0;
  static const double dividerThicknessLarge = 2.0;

  // ==================== Elevation / Shadow ====================
  static const double elevationSmall = 1.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;
  static const double elevationXL = 12.0;

  // ==================== Common Padding Combinations ====================
  static const EdgeInsets paddingNone = EdgeInsets.zero;
  static const EdgeInsets paddingSmall = EdgeInsets.all(spacing4);
  static const EdgeInsets paddingMedium = EdgeInsets.all(spacing8);
  static const EdgeInsets paddingStandard = EdgeInsets.all(spacing16);
  static const EdgeInsets paddingLarge = EdgeInsets.all(spacing24);
  static const EdgeInsets paddingXL = EdgeInsets.all(spacing32);

  // Horizontal padding
  static const EdgeInsets paddingHorizontalSmall =
      EdgeInsets.symmetric(horizontal: spacing4);
  static const EdgeInsets paddingHorizontalMedium =
      EdgeInsets.symmetric(horizontal: spacing8);
  static const EdgeInsets paddingHorizontalStandard =
      EdgeInsets.symmetric(horizontal: spacing16);
  static const EdgeInsets paddingHorizontalLarge =
      EdgeInsets.symmetric(horizontal: spacing24);

  // Vertical padding
  static const EdgeInsets paddingVerticalSmall =
      EdgeInsets.symmetric(vertical: spacing4);
  static const EdgeInsets paddingVerticalMedium =
      EdgeInsets.symmetric(vertical: spacing8);
  static const EdgeInsets paddingVerticalStandard =
      EdgeInsets.symmetric(vertical: spacing16);
  static const EdgeInsets paddingVerticalLarge =
      EdgeInsets.symmetric(vertical: spacing24);

  // ==================== Common Border Radius Combinations ====================
  static BorderRadius borderRadiusSmall = BorderRadius.circular(radiusSmall);
  static BorderRadius borderRadiusMedium = BorderRadius.circular(radiusMedium);
  static BorderRadius borderRadiusLarge = BorderRadius.circular(radiusLarge);
  static BorderRadius borderRadiusXL = BorderRadius.circular(radiusXL);
  static BorderRadius borderRadiusXXL = BorderRadius.circular(radiusXXL);

  // ==================== Opacity Values ====================
  static const double opacityDisabled = 0.5;
  static const double opacityHovered = 0.8;
  static const double opacityLight = 0.1;
  static const double opacityMedium = 0.5;

  static double? get spacing28 => null;
}
