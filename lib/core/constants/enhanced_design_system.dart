import 'package:flutter/material.dart';

/// ============================================================================
/// ENHANCED DESIGN SYSTEM - DIGITAL FINTECH PRO
/// ============================================================================
/// Comprehensive design tokens for:
/// - Advanced typography
/// - Spacing scales
/// - Animation curves and durations
/// - Color semantics
/// - Size tokens
/// - Shadow systems
/// ============================================================================

class EnhancedDesignSystem {
  // ==================== TYPOGRAPHY ====================
  // Display fonts - 32px, 28px, 24px (Marketing/Hero sections)
  static const TextStyle displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.3,
  );

  static const TextStyle displaySmall = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  // Headline fonts - 20px, 18px, 16px (Section/Card titles)
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.2,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  // Title fonts - 14px, 13px, 12px (Card titles, list items)
  static const TextStyle titleLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // Body fonts - 14px, 13px, 12px (Regular text)
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: Color(0xFF6B7280),
  );

  // Label fonts - 12px, 11px, 10px (Labels, badges)
  static const TextStyle labelLarge = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // Caption fonts - 11px, 10px (Captions, hints, timestamps)
  static const TextStyle captionLarge = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: Color(0xFF9CA3AF),
  );

  static const TextStyle captionSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: Color(0xFF9CA3AF),
  );

  // ==================== SPACING SYSTEM ====================
  /// Micro spacing (2px) - Tight spacing
  static const double spacing2 = 2;

  /// Extra small spacing (4px) - Very compact
  static const double spacing4 = 4;

  /// Small spacing (8px) - Compact
  static const double spacing8 = 8;

  /// Medium-small spacing (12px) - Comfortable
  static const double spacing12 = 12;

  /// Medium spacing (16px) - Standard
  static const double spacing16 = 16;

  /// Medium-large spacing (20px) - Spacious
  static const double spacing20 = 20;

  /// Large spacing (24px) - Very spacious
  static const double spacing24 = 24;

  /// Extra large spacing (32px) - Section separators
  static const double spacing32 = 32;

  /// 2XL spacing (40px) - Major sections
  static const double spacing40 = 40;

  /// 3XL spacing (48px) - Full screen breaks
  static const double spacing48 = 48;

  // ==================== BORDER RADIUS ====================
  /// Extra small radius (4px) - Tight corners
  static const double radiusXS = 4;

  /// Small radius (8px) - Standard corners
  static const double radiusSM = 8;

  /// Medium radius (12px) - Relaxed corners
  static const double radiusMD = 12;

  /// Large radius (16px) - Generous corners
  static const double radiusLG = 16;

  /// Extra large radius (24px) - Very round
  static const double radiusXL = 24;

  /// Full radius (50%) - Circles/pills
  static const double radiusFull = 999;

  // ==================== SIZE TOKENS ====================
  /// Icon sizes
  static const double iconXS = 16;
  static const double iconSM = 20;
  static const double iconMD = 24;
  static const double iconLG = 32;
  static const double iconXL = 48;

  /// Button heights
  static const double buttonHeightSM = 36;
  static const double buttonHeightMD = 44;
  static const double buttonHeightLG = 52;

  /// Input field height
  static const double inputHeight = 44;

  /// Chip height
  static const double chipHeight = 28;

  /// AppBar height (Material app bar)
  static const double appBarHeight = 56;

  // ==================== ANIMATION SYSTEM ====================
  /// Fast animations (150ms) - Micro interactions
  static const Duration durationFast = Duration(milliseconds: 150);

  /// Normal animations (300ms) - Standard transitions
  static const Duration durationNormal = Duration(milliseconds: 300);

  /// Slow animations (500ms) - Deliberate emphasis
  static const Duration durationSlow = Duration(milliseconds: 500);

  /// Very slow animations (800ms) - Complex sequences
  static const Duration durationVerySlow = Duration(milliseconds: 800);

  /// Smooth easing curve - Entrance animations
  static const Curve easeOutSmooth = Curves.easeOutCubic;

  /// Smooth easing curve - Exit animations
  static const Curve easeInSmooth = Curves.easeInCubic;

  /// Smooth easing curve - Bidirectional animations
  static const Curve easeInOutSmooth = Curves.easeInOutCubic;

  /// Bounce curve - Playful interactions
  static const Curve bounceCurve = Curves.elasticOut;

  /// Linear curve - Rotating elements
  static const Curve linearCurve = Curves.linear;

  // ==================== COLOR TOKENS ====================
  // All colours delegate to AppTheme for a single source of truth
  static const Color primaryColor = Color(0xFF4CAF50);
  static const Color primaryLight = Color(0xFF81C784);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primaryVeryLight = Color(0xFFE8F5E9);

  // Secondary — same as primary (no second brand hue)
  static const Color secondaryColor = Color(0xFF4CAF50);
  static const Color secondaryLight = Color(0xFF81C784);
  static const Color secondaryDark = Color(0xFF1B5E20);

  /// Semantic colors
  static const Color successColor = Color(0xFF16A34A);
  static const Color warningColor = Color(0xFFD97706);
  static const Color errorColor = Color(0xFFDC2626);
  static const Color infoColor = Color(0xFF2563EB);

  /// Neutral colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Neutral scale (grey)
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // ==================== SHADOW TOKENS ====================
  /// Shadow colors
  static const Color shadowColor = Color(0x1A000000);
  static const Color shadowDarkColor = Color(0x2D000000);

  // ==================== ELEVATION SYSTEM ====================
  /// Elevation 1 - Slight lift
  static const double elevation1 = 2;

  /// Elevation 2 - Noticeable lift
  static const double elevation2 = 4;

  /// Elevation 3 - Moderate lift
  static const double elevation3 = 8;

  /// Elevation 4 - High lift
  static const double elevation4 = 12;

  /// Elevation 5 - Very high lift
  static const double elevation5 = 16;

  // ==================== OPACITY TOKENS ====================
  /// Very faint (10%)
  static const double opacityXS = 0.1;

  /// Faint (20%)
  static const double opacitySM = 0.2;

  /// Light (40%)
  static const double opacityMD = 0.4;

  /// Medium (60%)
  static const double opacityLG = 0.6;

  /// Strong (80%)
  static const double opacityXL = 0.8;

  // ==================== ASPECT RATIOS ====================
  /// Square ratio (1:1)
  static const double aspectSquare = 1;

  /// Portrait ratio (3:4)
  static const double aspectPortrait = 3 / 4;

  /// Landscape ratio (4:3)
  static const double aspectLandscape = 4 / 3;

  /// Video ratio (16:9)
  static const double aspectVideo = 16 / 9;

  /// Wide ratio (21:9)
  static const double aspectWide = 21 / 9;

  // ==================== BREAK POINTS ====================
  /// Mobile breakpoint (< 600px)
  static const double breakpointMobile = 600;

  /// Tablet breakpoint (>= 600px, < 960px)
  static const double breakpointTablet = 960;

  /// Desktop breakpoint (>= 960px)
  static const double breakpointDesktop = 960;

  // ==================== UTILITY METHODS ====================

  /// Get spacing by scale (0-10)
  static double getSpacing(int scale) {
    return switch (scale) {
      0 => 0,
      1 => spacing2,
      2 => spacing4,
      3 => spacing8,
      4 => spacing12,
      5 => spacing16,
      6 => spacing20,
      7 => spacing24,
      8 => spacing32,
      9 => spacing40,
      10 => spacing48,
      _ => spacing16,
    };
  }

  /// Get icon size by scale
  static double getIconSize(IconSize size) {
    return switch (size) {
      IconSize.xs => iconXS,
      IconSize.sm => iconSM,
      IconSize.md => iconMD,
      IconSize.lg => iconLG,
      IconSize.xl => iconXL,
    };
  }

  /// Get border radius by scale
  static double getBorderRadius(BorderRadiusSize size) {
    return switch (size) {
      BorderRadiusSize.xs => radiusXS,
      BorderRadiusSize.sm => radiusSM,
      BorderRadiusSize.md => radiusMD,
      BorderRadiusSize.lg => radiusLG,
      BorderRadiusSize.xl => radiusXL,
      BorderRadiusSize.full => radiusFull,
    };
  }
}

/// Icon size scale enum
enum IconSize { xs, sm, md, lg, xl }

/// Border radius scale enum
enum BorderRadiusSize { xs, sm, md, lg, xl, full }

/// Animation preset enum
enum AnimationPreset {
  fade,
  slideUp,
  slideDown,
  slideLeft,
  slideRight,
  scale,
  rotate,
}

/// ============================================================================
/// ANIMATION UTILITY METHODS
/// ============================================================================

class AnimationUtils {
  /// Create a fade animation
  static Animation<double> createFadeAnimation(
    AnimationController controller, {
    Curve curve = Curves.easeInOutCubic,
  }) {
    return Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create a scale animation
  static Animation<double> createScaleAnimation(
    AnimationController controller, {
    double begin = 0,
    double end = 1,
    Curve curve = Curves.elasticOut,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create a slide animation
  static Animation<Offset> createSlideAnimation(
    AnimationController controller, {
    Offset begin = const Offset(0, 1),
    Offset end = Offset.zero,
    Curve curve = Curves.easeOutCubic,
  }) {
    return Tween<Offset>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create a rotation animation
  static Animation<double> createRotateAnimation(
    AnimationController controller, {
    double turns = 1,
    Curve curve = Curves.linear,
  }) {
    return Tween<double>(begin: 0, end: turns).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create a color animation
  static Animation<Color?> createColorAnimation(
    AnimationController controller, {
    required Color begin,
    required Color end,
    Curve curve = Curves.easeInOutCubic,
  }) {
    return ColorTween(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }
}

/// ============================================================================
/// COLOR UTILITIES
/// ============================================================================

extension ColorUtils on Color {
  /// Get luminance to determine if color is light or dark
  bool get isLight => computeLuminance() > 0.5;

  bool get isDark => !isLight;

  /// Brighten color by percentage (0.0 - 1.0)
  Color brighten(double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  /// Darken color by percentage (0.0 - 1.0)
  Color darken(double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  /// Get contrast color (black or white)
  Color get contrastColor => isLight ? Colors.black : Colors.white;
}
