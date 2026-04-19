import 'package:flutter/material.dart';

/// Comprehensive Design Tokens for SecureWealth Guardian
/// Implements a complete design system with spacing, sizing, and typography scales

class DesignTokens {
  // ============== SPACING SCALE ==============
  // Based on 4px base unit for precise alignment
  static const double spacing0 = 0;
  static const double spacing1 = 2;
  static const double spacing2 = 4;
  static const double spacing3 = 6;
  static const double spacing4 = 8;
  static const double spacing5 = 10;
  static const double spacing6 = 12;
  static const double spacing7 = 14;
  static const double spacing8 = 16;
  static const double spacing9 = 18;
  static const double spacing10 = 20;
  static const double spacing11 = 22;
  static const double spacing12 = 24;
  static const double spacing13 = 28;
  static const double spacing14 = 32;
  static const double spacing15 = 36;
  static const double spacing16 = 40;
  static const double spacing17 = 44;
  static const double spacing18 = 48;
  static const double spacing19 = 52;
  static const double spacing20 = 56;
  static const double spacing24 = 64;
  static const double spacing28 = 72;
  static const double spacing32 = 80;
  static const double spacing36 = 88;
  static const double spacing40 = 96;

  // Semantic spacing tokens
  static const double spacingNone = 0;
  static const double spacingXs = spacing2;
  static const double spacingSm = spacing4;
  static const double spacingMd = spacing6;
  static const double spacingLg = spacing8;
  static const double spacingXl = spacing12;
  static const double spacing2xl = spacing16;
  static const double spacing3xl = spacing20;

  // ============== SIZING SCALE ==============
  // For icons, components, and layout sizing
  static const double sizeXs = 16;
  static const double sizeSm = 20;
  static const double sizeMd = 24;
  static const double sizeLg = 32;
  static const double sizeXl = 40;
  static const double size2xl = 48;
  static const double size3xl = 64;
  static const double size4xl = 80;

  // ============== BORDER RADIUS ==============
  static const double radiusXs = 2;
  static const double radiusSm = 4;
  static const double radiusMd = 6;
  static const double radiusLg = 8;
  static const double radiusXl = 12;
  static const double radius2xl = 16;
  static const double radius3xl = 20;
  static const double radiusFull = 999;

  // ============== STROKE WIDTH ==============
  static const double strokeThin = 0.5;
  static const double strokeLight = 1;
  static const double strokeMedium = 1.5;
  static const double strokeBold = 2;
  static const double strokeExtraBold = 3;

  // ============== TYPOGRAPHY SIZES ==============
  // Font sizes in pixels
  static const double fontSizeXs = 10;
  static const double fontSizeSm = 12;
  static const double fontSizeMd = 14;
  static const double fontSizeLg = 16;
  static const double fontSizeXl = 18;
  static const double fontSize2xl = 20;
  static const double fontSize3xl = 24;
  static const double fontSize4xl = 28;
  static const double fontSize5xl = 32;
  static const double fontSize6xl = 36;
  static const double fontSize7xl = 40;

  // Body text sizes
  static const double fontSizeBody = fontSizeMd; // 14px
  static const double fontSizeBodySmall = fontSizeSm; // 12px

  // Heading sizes
  static const double fontSizeHeading1 = fontSize6xl; // 36px
  static const double fontSizeHeading2 = fontSize5xl; // 32px
  static const double fontSizeHeading3 = fontSize4xl; // 28px
  static const double fontSizeHeading4 = fontSize3xl; // 24px
  static const double fontSizeHeading5 = fontSize2xl; // 20px
  static const double fontSizeHeading6 = fontSizeXl; // 18px

  // Display sizes
  static const double fontSizeDisplay1 = fontSize7xl; // 40px
  static const double fontSizeDisplay2 = fontSize6xl; // 36px
  static const double fontSizeDisplay3 = fontSize5xl; // 32px

  // ============== LINE HEIGHT SCALE ==============
  // For improved readability and vertical rhythm
  static const double lineHeightTight = 1.2;
  static const double lineHeightSnug = 1.375;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.625;
  static const double lineHeightLoose = 2;

  // ============== LETTER SPACING ==============
  // For tracking/kerning adjustments
  static const double letterSpacingTighter = -0.05;
  static const double letterSpacingTight = -0.025;
  static const double letterSpacingNormal = 0;
  static const double letterSpacingWide = 0.025;
  static const double letterSpacingWider = 0.05;
  static const double letterSpacingWidest = 0.1;

  // ============== OPACITY SCALE ==============
  static const double opacityDisabled = 0.5;
  static const double opacityHovered = 0.08;
  static const double opacityFocused = 0.12;
  static const double opacityPressed = 0.12;
  static const double opacityDrag = 0.16;
  static const double opacyLowEmphasis = 0.38;
  static const double opacityMediumEmphasis = 0.6;
  static const double opacityHighEmphasis = 1;

  // ============== ANIMATION DURATIONS ==============
  static const Duration durationFast = Duration(milliseconds: 100);
  static const Duration durationNormal = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 500);
  static const Duration durationVerySlow = Duration(milliseconds: 800);

  // ============== ANIMATION CURVES ==============
  // Commonly used animation curves
  static const String curveEaseInOut = 'easeInOut';
  static const String curveEaseIn = 'easeIn';
  static const String curveEaseOut = 'easeOut';
  static const String curveCubicBezier = 'cubicBezier';

  // ============== ELEVATION/Z-INDEX ==============
  static const double elevationNone = 0;
  static const double elevationLow = 2;
  static const double elevationMedium = 4;
  static const double elevationHigh = 8;
  static const double elevationVeryHigh = 16;
  static const double elevationTop = 24;

  // ============== CONTAINER SIZING ==============
  static const double containerSmallWidth = 280;
  static const double containerMediumWidth = 400;
  static const double containerLargeWidth = 600;
  static const double containerMaxWidth = 1200;

  // ============== BREAKPOINTS ==============
  static const double breakpointXs = 360;
  static const double breakpointSm = 540;
  static const double breakpointMd = 720;
  static const double breakpointLg = 900;
  static const double breakpointXl = 1200;

  // ============== SHADOW DEFINITIONS ==============
  static const String shadowXs = '0 1px 2px 0 rgba(0, 0, 0, 0.05)';
  static const String shadowSm =
      '0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06)';
  static const String shadowMd =
      '0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06)';
  static const String shadowLg =
      '0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05)';
  static const String shadowXl =
      '0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04)';
  static const String shadow2xl = '0 25px 50px -12px rgba(0, 0, 0, 0.25)';

  // ============== COMMON PADDING COMBINATIONS ==============
  static const EdgeInsets paddingXs = EdgeInsets.all(spacing2);
  static const EdgeInsets paddingSm = EdgeInsets.all(spacing4);
  static const EdgeInsets paddingMd = EdgeInsets.all(spacing6);
  static const EdgeInsets paddingLg = EdgeInsets.all(spacing8);
  static const EdgeInsets paddingXl = EdgeInsets.all(spacing12);
  static const EdgeInsets padding2xl = EdgeInsets.all(spacing16);
  static const EdgeInsets padding3xl = EdgeInsets.all(spacing20);

  // Card padding
  static const EdgeInsets cardPaddingSmall = EdgeInsets.all(spacing6);
  static const EdgeInsets cardPaddingMedium = EdgeInsets.all(spacing8);
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(spacing12);

  // Horizontal/Vertical padding
  static const EdgeInsets paddingHorizontalMd =
      EdgeInsets.symmetric(horizontal: spacing6);
  static const EdgeInsets paddingHorizontalLg =
      EdgeInsets.symmetric(horizontal: spacing8);
  static const EdgeInsets paddingVerticalMd =
      EdgeInsets.symmetric(vertical: spacing6);
  static const EdgeInsets paddingVerticalLg =
      EdgeInsets.symmetric(vertical: spacing8);

  // ============== INPUT FIELD SIZING ==============
  static const double inputFieldHeight = 48;
  static const double inputFieldHeightSmall = 40;
  static const double inputFieldHeightLarge = 56;
  static const double inputFieldPadding = spacing4;

  // ============== BUTTON SIZING ==============
  static const double buttonHeightSmall = 32;
  static const double buttonHeightMedium = 40;
  static const double buttonHeightLarge = 48;
  static const double buttonHeightXl = 56;

  static const double buttonPaddingHorizontalSmall = spacing3;
  static const double buttonPaddingHorizontalMedium = spacing4;
  static const double buttonPaddingHorizontalLarge = spacing6;

  // ============== CHIP SIZING ==============
  static const double chipHeight = 32;
  static const EdgeInsets chipPadding =
      EdgeInsets.symmetric(horizontal: spacing3, vertical: spacing2);

  // ============== LIST ITEM SIZING ==============
  static const double listItemHeight = 56;
  static const double listItemHeightSmall = 48;
  static const double listItemHeightLarge = 64;

  // ============== CARD SIZING ==============
  static const double cardElevation = 0;
  static const double cardBorderRadius = radiusLg;

  // ============== DIVIDER/SEPARATOR ==============
  static const double dividerThickness = 1;
  static const double dividerThicknessBold = 2;

  // ============== ICON SIZING ==============
  static const double iconSizeXs = 16;
  static const double iconSizeSm = 20;
  static const double iconSizeMd = 24;
  static const double iconSizeLg = 32;
  static const double iconSizeXl = 48;

  // ============== AVATAR SIZING ==============
  static const double avatarSizeXs = 24;
  static const double avatarSizeSm = 32;
  static const double avatarSizeMd = 40;
  static const double avatarSizeLg = 56;
  static const double avatarSizeXl = 80;

  // ============== COMMON GAPS ==============
  static const double gapXs = spacing2;
  static const double gapSm = spacing4;
  static const double gapMd = spacing6;
  static const double gapLg = spacing8;
  static const double gapXl = spacing12;
  static const double gap2xl = spacing16;

  // ============== FOCUS RING ==============
  static const double focusRingWidth = 2;
  static const double focusRingGap = 2;

  // ============== POINTER SIZE ==============
  static const double pointerSize = 48; // Minimum touch target size
}

// ============== EDGE INSETS SHORTCUTS ==============
extension EdgeInsetsShortcuts on EdgeInsets {
  static EdgeInsets only({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) =>
      EdgeInsets.only(left: left, top: top, right: right, bottom: bottom);

  static EdgeInsets symmetric({
    double horizontal = 0,
    double vertical = 0,
  }) =>
      EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);
}

// ============== BORDER RADIUS SHORTCUTS ==============
extension BorderRadiusShortcuts on BorderRadius {
  static BorderRadius circle() =>
      BorderRadius.circular(DesignTokens.radiusFull);
  static BorderRadius all(double radius) => BorderRadius.circular(radius);
  static BorderRadius only({
    double topLeft = 0,
    double topRight = 0,
    double bottomLeft = 0,
    double bottomRight = 0,
  }) =>
      BorderRadius.only(
        topLeft: Radius.circular(topLeft),
        topRight: Radius.circular(topRight),
        bottomLeft: Radius.circular(bottomLeft),
        bottomRight: Radius.circular(bottomRight),
      );
}

// Extension to use tokens easily
extension DesignTokensExtension on BuildContext {
  /// Get common padding values
  EdgeInsets get paddingXs => EdgeInsets.all(DesignTokens.spacingXs);
  EdgeInsets get paddingSm => EdgeInsets.all(DesignTokens.spacingSm);
  EdgeInsets get paddingMd => EdgeInsets.all(DesignTokens.spacingMd);
  EdgeInsets get paddingLg => EdgeInsets.all(DesignTokens.spacingLg);
  EdgeInsets get paddingXl => EdgeInsets.all(DesignTokens.spacingXl);

  /// Get common gap values
  double get gapXs => DesignTokens.gapXs;
  double get gapSm => DesignTokens.gapSm;
  double get gapMd => DesignTokens.gapMd;
  double get gapLg => DesignTokens.gapLg;
  double get gapXl => DesignTokens.gapXl;

  /// Get common border radius
  BorderRadius get radiusXs => BorderRadius.circular(DesignTokens.radiusXs);
  BorderRadius get radiusSm => BorderRadius.circular(DesignTokens.radiusSm);
  BorderRadius get radiusMd => BorderRadius.circular(DesignTokens.radiusMd);
  BorderRadius get radiusLg => BorderRadius.circular(DesignTokens.radiusLg);
  BorderRadius get radiusXl => BorderRadius.circular(DesignTokens.radiusXl);
}
