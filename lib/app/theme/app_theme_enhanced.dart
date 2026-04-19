import 'package:flutter/material.dart';

/// Enhanced AppTheme for SecureWealth Guardian - Premium Fintech Design
/// Material 3 compliant with professional banking aesthetics
class AppTheme {
  /// ============== BRAND COLORS =====================
  /// Primary banking blue - trust and security
  static const Color primaryColor = Color(0xFF0066CC);
  static const Color primaryDark = Color(0xFF004A99);
  static const Color primaryLight = Color(0xFF4D94FF);
  static const Color primaryLighter = Color(0xFFE3F2FD);

  /// Accent - vibrant teal for highlights
  static const Color accentColor = Color(0xFF00BFA5);
  static const Color accentDark = Color(0xFF008B7D);
  static const Color accentLight = Color(0xFF26D4C0);

  /// ============== SEMANTIC COLORS ==================
  /// Status & feedback colors
  static const Color successColor = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFC8E6C9);
  static const Color warningColor = Color(0xFFFFB74D);
  static const Color warningLight = Color(0xFFFFE0B2);
  static const Color dangerColor = Color(0xFFEF5350);
  static const Color dangerLight = Color(0xFFEFCDD5);
  static const Color infoColor = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFBBDEFB);

  /// ============== NEUTRAL COLORS ===================
  /// Light theme neutrals - clean and minimal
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

  /// ============== DARK MODE COLORS =================
  /// Careful selection for eye comfort and readability
  static const Color darkBackground = Color(0xFF0F1419);
  static const Color darkSurface = Color(0xFF1A1F2B);
  static const Color darkCard = Color(0xFF252D3D);
  static const Color darkBorder = Color(0xFF3A4249);

  /// ============== SHADOW DEFINITIONS ===============
  static final List<BoxShadow> subtleShadow = [
    BoxShadow(
      color: black.withOpacity(0.05),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  static final List<BoxShadow> standardShadow = [
    BoxShadow(
      color: black.withOpacity(0.1),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  static final List<BoxShadow> prominentShadow = [
    BoxShadow(
      color: black.withOpacity(0.15),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  /// ============== LIGHT THEME ====================
  static ThemeData get lightTheme {
    const ColorScheme lightColorScheme = ColorScheme.light(
      primary: primaryColor,
      onPrimary: white,
      primaryContainer: primaryLight,
      onPrimaryContainer: primaryDark,
      secondary: accentColor,
      onSecondary: white,
      secondaryContainer: accentLight,
      onSecondaryContainer: accentDark,
      tertiary: infoColor,
      onTertiary: white,
      tertiaryContainer: infoLight,
      onTertiaryContainer: infoColor,
      error: dangerColor,
      onError: white,
      errorContainer: dangerLight,
      onErrorContainer: dangerColor,
      surface: white,
      onSurface: grey900,
      surfaceVariant: grey100,
      onSurfaceVariant: grey700,
      outline: grey400,
      outlineVariant: grey300,
      scrim: black,
      inverseSurface: grey900,
      inversePrimary: primaryLight,
      shadow: black,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: lightColorScheme,
      scaffoldBackgroundColor: grey50,

      // ============== APP BAR STYLING ==================
      appBarTheme: AppBarTheme(
        backgroundColor: white,
        foregroundColor: grey900,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: grey900,
        ),
        iconTheme: const IconThemeData(color: grey700),
        shape: const Border(
          bottom: BorderSide(color: grey200, width: 1),
        ),
      ),

      // ============== CARD STYLING ====================
      cardTheme: CardThemeData(
        color: white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: grey200, width: 1),
        ),
        margin: const EdgeInsets.all(0),
      ),

      // ============== BUTTON STYLING =================
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ============== INPUT FIELD STYLING =============
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: grey50,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: grey300, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: grey300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: dangerColor, width: 1),
        ),
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: grey600,
        ),
        hintStyle: const TextStyle(
          fontSize: 14,
          color: grey400,
        ),
        helperStyle: const TextStyle(
          fontSize: 12,
          color: grey500,
        ),
        errorStyle: const TextStyle(
          fontSize: 12,
          color: dangerColor,
        ),
      ),

      // ============== TEXT STYLING ==================
      textTheme: const TextTheme(
        // Display styles - large headlines
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: grey900,
          letterSpacing: -0.5,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: grey900,
          letterSpacing: -0.5,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: grey900,
          letterSpacing: 0,
        ),

        // Headline styles - section headers
        headlineLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: grey900,
          letterSpacing: 0,
        ),
        headlineMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: grey900,
          letterSpacing: 0.15,
        ),
        headlineSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: grey900,
          letterSpacing: 0.15,
        ),

        // Title styles
        titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: grey900,
          letterSpacing: 0.15,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: grey900,
          letterSpacing: 0.1,
        ),
        titleSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: grey700,
          letterSpacing: 0.1,
        ),

        // Body styles - main content
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: grey900,
          letterSpacing: 0.15,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: grey700,
          letterSpacing: 0.25,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: grey600,
          letterSpacing: 0.4,
        ),

        // Label styles - badges, tags, labels
        labelLarge: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: grey900,
          letterSpacing: 0.5,
        ),
        labelMedium: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: grey700,
          letterSpacing: 0.5,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: grey600,
          letterSpacing: 0.5,
        ),
      ),

      // ============== CHIP STYLING ===================
      chipTheme: ChipThemeData(
        backgroundColor: grey100,
        selectedColor: primaryColor,
        secondarySelectedColor: accentColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: grey900,
        ),
        side: const BorderSide(color: grey300, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // ============== DIALOG STYLING ================
      dialogTheme: DialogThemeData(
        backgroundColor: white,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: grey900,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: grey700,
        ),
      ),

      // ============== BOTTOM SHEET STYLING =========
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: white,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
      ),

      // ============== FAB STYLING ===================
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: white,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // ============== BOTTOM NAV STYLING ===========
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: primaryColor,
        unselectedItemColor: grey500,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // ============== SWITCH & CHECKBOX =============
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(
          MaterialStateColor.resolveWith(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return primaryColor;
              }
              return grey400;
            },
          ),
        ),
        trackColor: WidgetStatePropertyAll(
          MaterialStateColor.resolveWith(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return primaryLight;
              }
              return grey300;
            },
          ),
        ),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStatePropertyAll(
          MaterialStateColor.resolveWith(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return primaryColor;
              }
              return white;
            },
          ),
        ),
        side: const BorderSide(color: grey300, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),

      // ============== DIVIDER & SEPARATOR ==========
      dividerTheme: const DividerThemeData(
        color: grey200,
        thickness: 1,
        space: 16,
      ),

      // ============== PROGRESS INDICATOR ==========
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primaryColor,
        linearTrackColor: grey200,
        circularTrackColor: grey200,
      ),
    );
  }

  /// ============== DARK THEME =====================
  static ThemeData get darkTheme {
    final ColorScheme darkColorScheme = ColorScheme.dark(
      primary: primaryLight,
      onPrimary: primaryDark,
      primaryContainer: primaryColor,
      onPrimaryContainer: primaryLight,
      secondary: accentLight,
      onSecondary: accentDark,
      secondaryContainer: accentColor,
      onSecondaryContainer: accentLight,
      tertiary: infoColor,
      onTertiary: darkBackground,
      tertiaryContainer: infoLight,
      onTertiaryContainer: infoColor,
      error: dangerColor,
      onError: primaryDark,
      surface: darkSurface,
      onSurface: white,
      surfaceVariant: darkCard,
      onSurfaceVariant: grey400,
      outline: grey600,
      outlineVariant: grey800,
      scrim: Color(0xFF000000),
      inverseSurface: grey200,
      inversePrimary: primaryColor,
      shadow: black,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: darkColorScheme,
      scaffoldBackgroundColor: darkBackground,

      // Similar customizations as light theme but with dark colors
      appBarTheme: AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: white,
        ),
        iconTheme: const IconThemeData(color: grey400),
        shape: Border(
          bottom: BorderSide(color: darkBorder, width: 1),
        ),
      ),

      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: darkBorder, width: 1),
        ),
      ),

      // ... (other theme configs similar to lightTheme but with dark colors)
    );
  }

  /// ============== CUSTOM METHODS ==================
  /// Get shadow based on elevation level
  static List<BoxShadow> getShadow(double elevation) {
    if (elevation <= 2) {
      return subtleShadow;
    } else if (elevation <= 8) {
      return standardShadow;
    } else {
      return prominentShadow;
    }
  }

  /// Get gradient for premium cards
  static LinearGradient getPremiumGradient({bool isDark = false}) {
    if (isDark) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          darkCard,
          darkCard.withOpacity(0.7),
        ],
      );
    }
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primaryLight.withOpacity(0.1),
        accentLight.withOpacity(0.1),
      ],
    );
  }
}
