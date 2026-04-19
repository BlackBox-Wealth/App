import 'package:flutter/material.dart';
import '../constants/design_tokens.dart';

/// Component Styles for SecureWealth Guardian
/// Pre-built, consistent styling for all UI components

class ComponentStyles {
  // ============== CARD STYLES ==============
  /// Standard card with minimal elevation
  static CardTheme get standardCard => CardTheme(
        elevation: DesignTokens.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
        ),
        clipBehavior: Clip.antiAlias,
      );

  /// Elevated card with higher shadow
  static CardTheme get elevatedCard => CardTheme(
        elevation: DesignTokens.elevationHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
        ),
      );

  /// Outlined card instead of elevated
  static CardTheme get outlinedCard => CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
          side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
      );

  // ============== BUTTON STYLES ==============
  /// Primary button - prominent, full-color
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0066CC),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing12,
          vertical: DesignTokens.spacing3,
        ),
        minimumSize: const Size(
            DesignTokens.buttonHeightMedium, DesignTokens.buttonHeightMedium),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
        textStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeLg,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      );

  /// Secondary button - outlined, transparent
  static ButtonStyle get secondaryButtonStyle => OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF0066CC),
        side: const BorderSide(
          color: Color(0xFF0066CC),
          width: 2,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing12,
          vertical: DesignTokens.spacing3,
        ),
        minimumSize: const Size(
            DesignTokens.buttonHeightMedium, DesignTokens.buttonHeightMedium),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
      );

  /// Tertiary/Text button - minimal styling
  static ButtonStyle get tertiaryButtonStyle => TextButton.styleFrom(
        foregroundColor: const Color(0xFF0066CC),
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing4,
          vertical: DesignTokens.spacing2,
        ),
        textStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeLg,
          fontWeight: FontWeight.w600,
        ),
      );

  /// Danger button - for destructive actions
  static ButtonStyle get dangerButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFEF5350),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing12,
          vertical: DesignTokens.spacing3,
        ),
        minimumSize: const Size(
            DesignTokens.buttonHeightMedium, DesignTokens.buttonHeightMedium),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
      );

  /// Small button variant
  static ButtonStyle get smallButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0066CC),
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing6,
          vertical: DesignTokens.spacing2,
        ),
        minimumSize: const Size(
            DesignTokens.buttonHeightSmall, DesignTokens.buttonHeightSmall),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
        ),
        textStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeSm,
          fontWeight: FontWeight.w600,
        ),
      );

  /// Large button variant
  static ButtonStyle get largeButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0066CC),
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing16,
          vertical: DesignTokens.spacing4,
        ),
        minimumSize: const Size(
            DesignTokens.buttonHeightLarge, DesignTokens.buttonHeightLarge),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
        ),
        textStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeLg,
          fontWeight: FontWeight.bold,
        ),
      );

  // ============== INPUT FIELD STYLES ==============
  /// Standard input decoration
  static InputDecoration get standardInputDecoration => InputDecoration(
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        contentPadding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing4,
          vertical: DesignTokens.spacing3,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: Color(0xFF0066CC),
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: Color(0xFFEF5350),
            width: 1,
          ),
        ),
        labelStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeMd,
          fontWeight: FontWeight.w500,
          color: Color(0xFF757575),
        ),
        hintStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeMd,
          color: Color(0xFFBDBDBD),
        ),
      );

  // ============== LIST ITEM STYLES ==============
  /// Standard list tile styling is handled through ThemeData

  // ============== CHIP STYLES ==============
  /// Standard chip styling
  static ChipThemeData get standardChip => ChipThemeData(
        backgroundColor: const Color(0xFFF5F5F5),
        selectedColor: const Color(0xFF0066CC),
        padding: EdgeInsets.symmetric(
          horizontal: DesignTokens.spacing3,
          vertical: DesignTokens.spacing2,
        ),
        labelStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeSm,
          fontWeight: FontWeight.w500,
          color: Color(0xFF212121),
        ),
        side: const BorderSide(
          color: Color(0xFFE0E0E0),
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusFull),
        ),
      );

  // ============== DIALOG STYLES ==============
  /// Standard dialog theme
  static DialogTheme get standardDialog => DialogTheme(
        backgroundColor: Colors.white,
        elevation: DesignTokens.elevationVeryHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusXl),
        ),
        titleTextStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeHeading5,
          fontWeight: FontWeight.w600,
          color: Color(0xFF212121),
        ),
        contentTextStyle: const TextStyle(
          fontSize: DesignTokens.fontSizeMd,
          fontWeight: FontWeight.w400,
          color: Color(0xFF616161),
        ),
      );

  // ============== BADGE STYLES ==============
  /// Standard badge - for notification counts
  static BoxDecoration get badgeDecoration => BoxDecoration(
        color: const Color(0xFFEF5350),
        borderRadius: BorderRadius.circular(DesignTokens.radiusFull),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      );

  /// Success badge - for positive states
  static BoxDecoration get successBadgeDecoration => BoxDecoration(
        color: const Color(0xFF4CAF50),
        borderRadius: BorderRadius.circular(DesignTokens.radiusFull),
      );

  // ============== DIVIDER STYLES ==============
  /// Standard divider
  static Divider get standardDivider => Divider(
        color: const Color(0xFFE0E0E0),
        thickness: DesignTokens.dividerThickness,
        height: DesignTokens.spacing8,
      );

  // ============== SHADOW DEFINITIONS ==============
  /// Subtle shadow - for hover states
  static List<BoxShadow> get subtleShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: DesignTokens.spacing4,
          offset: const Offset(0, DesignTokens.spacing2),
        ),
      ];

  /// Standard shadow - for cards
  static List<BoxShadow> get standardShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: DesignTokens.spacing6,
          offset: const Offset(0, DesignTokens.spacing3),
        ),
      ];

  /// Prominent shadow - for modals/dialogs
  static List<BoxShadow> get prominentShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: DesignTokens.spacing12,
          offset: const Offset(0, DesignTokens.spacing4),
        ),
      ];

  // ============== GRADIENT DEFINITIONS ==============
  /// Primary gradient - for premium headers
  static LinearGradient get primaryGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFF0066CC),
          const Color(0xFF004A99),
        ],
      );

  /// Accent gradient - for CTAs
  static LinearGradient get accentGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFF00BFA5),
          const Color(0xFF008B7D),
        ],
      );

  /// Success gradient - for completion states
  static LinearGradient get successGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFF4CAF50),
          const Color(0xFF388E3C),
        ],
      );

  /// Warning gradient - for alert states
  static LinearGradient get warningGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFFFFB74D),
          const Color(0xFFFFA726),
        ],
      );

  // ============== BORDER DEFINITIONS ==============
  /// Subtle border
  static BorderSide get subtleBorder => const BorderSide(
        color: Color(0xFFE0E0E0),
        width: 1,
      );

  /// Standard border
  static BorderSide get standardBorder => const BorderSide(
        color: Color(0xFFBDBDBD),
        width: 1,
      );

  /// Primary border
  static BorderSide get primaryBorder => const BorderSide(
        color: Color(0xFF0066CC),
        width: 2,
      );

  /// Error border
  static BorderSide get errorBorder => const BorderSide(
        color: Color(0xFFEF5350),
        width: 1,
      );
}

/// Mixin for applying consistent component padding
mixin ComponentPadding {
  EdgeInsets get componentPaddingSmall => EdgeInsets.all(DesignTokens.spacing4);
  EdgeInsets get componentPaddingMedium =>
      EdgeInsets.all(DesignTokens.spacing6);
  EdgeInsets get componentPaddingLarge => EdgeInsets.all(DesignTokens.spacing8);
}

/// Mixin for applying consistent component borders
mixin ComponentBorder {
  BorderRadius get borderRadiusSmall =>
      BorderRadius.circular(DesignTokens.radiusSm);
  BorderRadius get borderRadiusMedium =>
      BorderRadius.circular(DesignTokens.radiusMd);
  BorderRadius get borderRadiusLarge =>
      BorderRadius.circular(DesignTokens.radiusLg);
}

/// Extension for quick component styling
extension ComponentStyleExtension on BuildContext {
  /// Get primary button style
  ButtonStyle get primaryButton => ComponentStyles.primaryButtonStyle;

  /// Get secondary button style
  ButtonStyle get secondaryButton => ComponentStyles.secondaryButtonStyle;

  /// Get standard card theme
  CardTheme get standardCard => ComponentStyles.standardCard;

  /// Get standard input decoration
  InputDecoration get standardInput => ComponentStyles.standardInputDecoration;
}
