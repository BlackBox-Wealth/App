// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// AppTheme for WealthVault Guardian
/// Minimal, consistent colour scheme
class AppTheme {
  // ==================== BRAND COLORS =====================
  static const Color primaryColor = Color(0xFF4CAF50);   // Light green — single primary
  static const Color primaryDark = Color(0xFF1B5E20);    // Deep green
  static const Color primaryLight = Color(0xFF81C784);   // Soft green
  static const Color primaryUltraLight = Color(0xFFE8F5E9); // Pale green tint

  static const Color accentColor = Color(0xFF4CAF50);    // Same as primary
  static const Color accentDark = Color(0xFF1B5E20);
  static const Color accentLight = Color(0xFF81C784);
  static const Color accentUltraLight = Color(0xFFE8F5E9);

  // ==================== SEMANTIC COLORS ====================
  // Kept intentionally restrained — only used for status indicators
  static const Color successColor = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color warningColor = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color dangerColor = Color(0xFFDC2626);
  static const Color dangerLight = Color(0xFFFEE2E2);
  static const Color infoColor = Color(0xFF2563EB);
  static const Color infoLight = Color(0xFFDBEAFE);

  // ==================== NEUTRAL COLORS ====================
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // ==================== BORDER RADIUS ====================
  static const double radiusXS = 4;
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 20;
  static const double radiusXXL = 24;

  // ==================== SPACING ====================
  static const double spacing2 = 2;
  static const double spacing4 = 4;
  static const double spacing8 = 8;
  static const double spacing12 = 12;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;
  static const double spacing32 = 32;
  static const double spacing48 = 48;

  // ==================== SHADOW DEFINITIONS ====================
  static final List<BoxShadow> shadowXS = [
    BoxShadow(
      color: black.withOpacity(0.05),
      blurRadius: 2,
      offset: const Offset(0, 1),
    ),
  ];

  static final List<BoxShadow> shadowSM = [
    BoxShadow(
      color: black.withOpacity(0.08),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  static final List<BoxShadow> shadowMD = [
    BoxShadow(
      color: black.withOpacity(0.1),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  static final List<BoxShadow> shadowLG = [
    BoxShadow(
      color: black.withOpacity(0.12),
      blurRadius: 12,
      offset: const Offset(0, 6),
    ),
  ];

  static final List<BoxShadow> shadowXL = [
    BoxShadow(
      color: black.withOpacity(0.15),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  /// Light Theme - Enhanced with Premium Fintech Design
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      onPrimary: white,
      primaryContainer: primaryUltraLight,
      onPrimaryContainer: primaryDark,
      secondary: accentColor,
      onSecondary: white,
      secondaryContainer: accentUltraLight,
      onSecondaryContainer: accentDark,
      tertiary: infoColor,
      onTertiary: white,
      error: dangerColor,
      onError: white,
      errorContainer: dangerLight,
      onErrorContainer: dangerColor,
      surface: white,
      onSurface: grey900,
      surfaceVariant: grey100,
      onSurfaceVariant: grey700,
      outline: grey300,
    ),
    scaffoldBackgroundColor: grey50,

    // ==================== APP BAR ====================
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: white,
      foregroundColor: grey900,
      centerTitle: false,
      titleTextStyle: _titleLarge.copyWith(
        color: grey900,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: const IconThemeData(color: Color(0xFF388E3C)),
      actionsIconTheme: const IconThemeData(color: Color(0xFF388E3C)),
      shadowColor: grey300.withOpacity(0.2),
      surfaceTintColor: Colors.transparent,
      shape: const Border(bottom: BorderSide(color: grey200, width: 1)),
    ),

    // ==================== CARDS ====================
    cardTheme: CardThemeData(
      color: white,
      elevation: 0,
      shadowColor: grey300.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: grey200, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
    ),

    // ==================== INPUT DECORATION ====================
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: grey50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      isDense: false,

      // Borders
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: grey300, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: grey300, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: dangerColor, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: dangerColor, width: 2),
      ),

      // Text Styles
      labelStyle: _bodyMedium.copyWith(
        color: grey700,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: _bodyMedium.copyWith(color: grey500),
      helperStyle: _bodySmall.copyWith(color: grey500),
      errorStyle: _bodySmall.copyWith(
        color: dangerColor,
        fontWeight: FontWeight.w500,
      ),

      // Prefix/Suffix
      prefixIconColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return primaryColor;
        }
        return grey500;
      }),
      suffixIconColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return primaryColor;
        }
        return grey500;
      }),
    ),

    // ==================== BUTTONS ====================
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: white,
        disabledBackgroundColor: grey300,
        disabledForegroundColor: grey500,
        elevation: 2,
        shadowColor: primaryColor.withOpacity(0.3),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: _buttonText.copyWith(fontWeight: FontWeight.w600, color: white),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryDark,
        side: BorderSide(color: primaryColor, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: _buttonText.copyWith(
          color: primaryDark,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryDark,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        textStyle: _buttonText.copyWith(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),

    // ==================== TEXT THEME ====================
    textTheme: _buildTextTheme(isDark: false),

    // ==================== DIVIDER ====================
    dividerColor: grey200,
    dividerTheme: DividerThemeData(color: grey200, thickness: 1, space: 16),

    // ==================== SNACKBAR ====================
    snackBarTheme: SnackBarThemeData(
      backgroundColor: grey900,
      contentTextStyle: _bodyMedium.copyWith(
        color: white,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 8,
      behavior: SnackBarBehavior.floating,
      actionTextColor: accentLight,
    ),

    // ==================== CHIP ====================
    chipTheme: ChipThemeData(
      backgroundColor: grey100,
      selectedColor: primaryColor,
      secondarySelectedColor: accentColor,
      side: const BorderSide(color: grey300, width: 1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      labelStyle: _bodyMedium.copyWith(
        color: grey900,
        fontWeight: FontWeight.w500,
      ),
    ),

    // ==================== BOTTOM SHEET ====================
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: white,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
    ),
  );

  /// Dark Theme (maintained for compatibility)
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: primaryLight,
      onPrimary: primaryDark,
      secondary: accentLight,
      onSecondary: accentDark,
      surface: grey900,
      onSurface: white,
      error: dangerColor,
      onError: dangerLight,
    ),
    scaffoldBackgroundColor: black,
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: grey900,
      foregroundColor: white,
      centerTitle: true,
      titleTextStyle: _titleLarge.copyWith(color: white),
    ),
    cardTheme: CardThemeData(
      color: grey900,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: grey800, width: 1),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: grey800,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: grey700, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: grey700, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: primaryLight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: dangerColor, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: dangerColor, width: 2),
      ),
      labelStyle: _bodyMedium.copyWith(color: grey300),
      hintStyle: _bodyMedium.copyWith(color: grey500),
      helperStyle: _bodySmall.copyWith(color: grey500),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryLight,
        foregroundColor: primaryDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: _buttonText,
        elevation: 0,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryLight,
        side: BorderSide(color: primaryLight, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: _buttonText.copyWith(color: primaryLight),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryLight,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        textStyle: _buttonText,
      ),
    ),
    textTheme: _buildTextTheme(isDark: true),
    dividerColor: grey800,
    dividerTheme: DividerThemeData(color: grey800, thickness: 1, space: 0),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: grey900,
      contentTextStyle: _bodyMedium.copyWith(color: white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 8,
    ),
  );

  // ==================== GRADIENT DEFINITIONS ====================

  /// Single hero gradient — used on all hero cards for consistency
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF388E3C), Color(0xFF66BB6A)],
  );

  /// Alias kept for compatibility
  static const LinearGradient accentGradient = primaryGradient;
  static const LinearGradient successGradient = primaryGradient;

  /// Background gradient (subtle)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [grey50, white],
  );

  // ==================== TEXT STYLES ====================

  static const TextStyle _displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.25,
    letterSpacing: -0.5,
  );

  static const TextStyle _displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.3,
    letterSpacing: -0.25,
  );

  static const TextStyle _headlineLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: 0,
  );

  static const TextStyle _headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.15,
  );

  static const TextStyle _headlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static const TextStyle _titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.27,
    letterSpacing: 0.1,
  );

  static const TextStyle _titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static const TextStyle _titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static const TextStyle _bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0.5,
  );

  static const TextStyle _bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  static const TextStyle _bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.33,
    letterSpacing: 0.4,
  );

  static const TextStyle _labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static const TextStyle _labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
    letterSpacing: 0.5,
  );

  static const TextStyle _labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.45,
    letterSpacing: 0.5,
  );

  static const TextStyle _buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static TextTheme _buildTextTheme({required bool isDark}) {
    final baseColor = isDark ? white : grey900;
    return TextTheme(
      displayLarge: _displayLarge.copyWith(color: baseColor),
      displayMedium: _displayMedium.copyWith(color: baseColor),
      headlineLarge: _headlineLarge.copyWith(color: baseColor),
      headlineMedium: _headlineMedium.copyWith(color: baseColor),
      headlineSmall: _headlineSmall.copyWith(color: baseColor),
      titleLarge: _titleLarge.copyWith(color: baseColor),
      titleMedium: _titleMedium.copyWith(color: baseColor),
      titleSmall: _titleSmall.copyWith(color: baseColor),
      bodyLarge: _bodyLarge.copyWith(color: isDark ? grey100 : grey900),
      bodyMedium: _bodyMedium.copyWith(color: isDark ? grey300 : grey700),
      bodySmall: _bodySmall.copyWith(color: isDark ? grey400 : grey600),
      labelLarge: _labelLarge.copyWith(color: baseColor),
      labelMedium: _labelMedium.copyWith(color: isDark ? grey300 : grey700),
      labelSmall: _labelSmall.copyWith(color: isDark ? grey400 : grey600),
    );
  }
}
