import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:secure_wealth_guardian/core/constants/enhanced_design_system.dart';

/// ============================================================================
/// UI UTILITIES & EXTENSIONS
/// ============================================================================
/// Provides extension methods and utilities for:
/// - Responsive sizing
/// - Adaptive layouts
/// - Device metrics
/// - Common UI patterns
/// - Safe area handling
/// ============================================================================

/// Device metrics and responsive utilities
class ResponsiveUtils {
  static late BuildContext _context;

  /// Initialize with build context
  static void init(BuildContext context) {
    _context = context;
  }

  /// Screen width
  static double get screenWidth => MediaQuery.of(_context).size.width;

  /// Screen height
  static double get screenHeight => MediaQuery.of(_context).size.height;

  /// Device padding/safe area
  static EdgeInsets get safePadding => MediaQuery.of(_context).padding;

  /// Device view insets (keyboard)
  static EdgeInsets get viewInsets => MediaQuery.of(_context).viewInsets;

  /// Keyboard height
  static double get keyboardHeight => viewInsets.bottom;

  /// Is keyboard visible
  static bool get isKeyboardVisible => keyboardHeight > 0;

  /// Device orientation
  static Orientation get orientation => MediaQuery.of(_context).orientation;

  /// Is landscape
  static bool get isLandscape => orientation == Orientation.landscape;

  /// Is portrait
  static bool get isPortrait => orientation == Orientation.portrait;

  /// Device pixel ratio (scaling factor)
  static double get devicePixelRatio =>
      MediaQuery.of(_context).devicePixelRatio;

  /// Text scaling factor
  static double get textScale => MediaQuery.of(_context).textScaleFactor;

  /// Is mobile device (width < 600)
  static bool get isMobile =>
      screenWidth < EnhancedDesignSystem.breakpointMobile;

  /// Is tablet (600 <= width < 960)
  static bool get isTablet =>
      screenWidth >= EnhancedDesignSystem.breakpointMobile &&
      screenWidth < EnhancedDesignSystem.breakpointDesktop;

  /// Is desktop (width >= 960)
  static bool get isDesktop =>
      screenWidth >= EnhancedDesignSystem.breakpointDesktop;

  /// Get responsive value based on breakpoint
  static T responsive<T>(
    T mobile, {
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }

  /// Get responsive font size
  static double getResponsiveFont(double baseSize) {
    return baseSize * textScale;
  }

  /// Get responsive spacing
  static double getResponsiveSpacing(double baseSpacing) {
    if (isDesktop) return baseSpacing * 1.2;
    if (isTablet) return baseSpacing * 1.1;
    return baseSpacing;
  }
}

/// ============================================================================
/// SIZING & LAYOUT EXTENSIONS
/// ============================================================================

/// Context extensions for sizing
extension SizingContext on BuildContext {
  /// Screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Percentage of screen width
  double percentWidth(double percent) {
    return screenWidth * (percent / 100);
  }

  /// Percentage of screen height
  double percentHeight(double percent) {
    return screenHeight * (percent / 100);
  }

  /// Safe area padding
  EdgeInsets get safePadding => MediaQuery.of(this).padding;

  /// Safe area bottom
  double get safeAreaBottom => MediaQuery.of(this).padding.bottom;

  /// Safe area top
  double get safeAreaTop => MediaQuery.of(this).padding.top;

  /// Keyboard height
  double get keyboardHeight => MediaQuery.of(this).viewInsets.bottom;

  /// Is keyboard visible
  bool get isKeyboardVisible => keyboardHeight > 0;

  /// Device orientation
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  bool get isLandscape => !isPortrait;

  /// Device type
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 960;
  bool get isDesktop => screenWidth >= 960;
}

/// ============================================================================
/// WIDGET EXTENSIONS
/// ============================================================================

/// Common widget wrapper extensions
extension PaddingExtension on Widget {
  /// Add padding all sides
  Widget paddingAll(double padding) {
    return Padding(
      padding: EdgeInsets.all(padding),
      child: this,
    );
  }

  /// Add custom padding
  Widget padding({
    double horizontal = 0,
    double vertical = 0,
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: top + vertical,
        bottom: bottom + vertical,
        left: left + horizontal,
        right: right + horizontal,
      ),
      child: this,
    );
  }

  /// Add padding symmetrically
  Widget paddingSymmetric({
    double horizontal = 0,
    double vertical = 0,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: vertical,
      ),
      child: this,
    );
  }

  /// Add top padding
  Widget paddingTop(double padding) {
    return Padding(
      padding: EdgeInsets.only(top: padding),
      child: this,
    );
  }

  /// Add bottom padding
  Widget paddingBottom(double padding) {
    return Padding(
      padding: EdgeInsets.only(bottom: padding),
      child: this,
    );
  }

  /// Add left padding
  Widget paddingLeft(double padding) {
    return Padding(
      padding: EdgeInsets.only(left: padding),
      child: this,
    );
  }

  /// Add right padding
  Widget paddingRight(double padding) {
    return Padding(
      padding: EdgeInsets.only(right: padding),
      child: this,
    );
  }

  /// Center widget
  Widget center() {
    return Center(child: this);
  }

  /// Add background color
  Widget withBackground(Color color) {
    return Container(
      color: color,
      child: this,
    );
  }

  /// Add decoration (border, border radius, shadow, etc.)
  Widget withDecoration({
    Color? color,
    BorderRadius? borderRadius,
    Border? border,
    BoxShadow? shadow,
    List<BoxShadow>? shadows,
    double? elevation,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        border: border,
        boxShadow: shadows ?? (shadow != null ? [shadow] : null),
      ),
      child: this,
    );
  }

  /// Make widget clickable
  Widget clickable(
    VoidCallback onTap, {
    bool haptic = true,
    Duration duration = const Duration(milliseconds: 100),
  }) {
    return GestureDetector(
      onTap: () {
        if (haptic) HapticFeedback.lightImpact();
        onTap();
      },
      child: this,
    );
  }

  /// Add border radius
  Widget withBorderRadius(double radius) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: this,
    );
  }

  /// Constrain dimensions
  Widget constrained({
    double? width,
    double? height,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: this,
    );
  }

  /// Full width
  Widget fullWidth() {
    return SizedBox(
      width: double.infinity,
      child: this,
    );
  }

  /// Full height
  Widget fullHeight() {
    return SizedBox(
      height: double.infinity,
      child: this,
    );
  }

  /// Make widget scrollable
  Widget scrollable({
    Axis scrollDirection = Axis.vertical,
    bool shrinkWrap = false,
  }) {
    return SingleChildScrollView(
      scrollDirection: scrollDirection,
      child: this,
    );
  }

  /// Add opacity
  Widget withOpacity(double opacity) {
    return Opacity(
      opacity: opacity,
      child: this,
    );
  }

  /// Expand in Row/Column
  Widget expand({int flex = 1}) {
    return Expanded(
      flex: flex,
      child: this,
    );
  }

  /// Make widget flexible
  Widget flexible({int flex = 1}) {
    return Flexible(
      flex: flex,
      child: this,
    );
  }

  /// Align widget
  Widget aligned(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: this,
    );
  }

  /// Add transform
  Widget transformed(Matrix4 transform) {
    return Transform(
      transform: transform,
      child: this,
    );
  }

  /// Add visibility
  Widget visible(bool isVisible) {
    return Visibility(
      visible: isVisible,
      child: this,
    );
  }

  /// Add elevation/shadow (Material widget required)
  Widget elevated(double elevation) {
    return Material(
      elevation: elevation,
      child: this,
    );
  }
}

/// ============================================================================
/// LAYOUT HELPERS
/// ============================================================================

/// Common layout widgets
class LayoutHelper {
  /// Horizontal spacer
  static Widget hSpacer(double width) => SizedBox(width: width);

  /// Vertical spacer
  static Widget vSpacer(double height) => SizedBox(height: height);

  /// Horizontal divider
  static Widget hDivider({
    double height = 1,
    Color color = const Color(0xFFE5E7EB),
    double? indent,
    double? endIndent,
  }) {
    return Divider(
      height: height,
      color: color,
      indent: indent,
      endIndent: endIndent,
    );
  }

  /// Vertical divider
  static Widget vDivider({
    double width = 1,
    Color color = const Color(0xFFE5E7EB),
    double? indent,
    double? endIndent,
  }) {
    return VerticalDivider(
      width: width,
      color: color,
      indent: indent,
      endIndent: endIndent,
    );
  }

  /// Horizontal row with spacing
  static Widget hRow(
    List<Widget> children, {
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
    double spacing = 8,
  }) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children
          .asMap()
          .entries
          .expand((e) => [
                e.value,
                if (e.key < children.length - 1) SizedBox(width: spacing),
              ])
          .toList(),
    );
  }

  /// Vertical column with spacing
  static Widget vColumn(
    List<Widget> children, {
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
    double spacing = 8,
  }) {
    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children
          .asMap()
          .entries
          .expand((e) => [
                e.value,
                if (e.key < children.length - 1) SizedBox(height: spacing),
              ])
          .toList(),
    );
  }

  /// Two column layout
  static Widget twoColumn({
    required Widget left,
    required Widget right,
    double spacing = 16,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
  }) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Expanded(child: left),
        SizedBox(width: spacing),
        Expanded(child: right),
      ],
    );
  }

  /// Three column layout
  static Widget threeColumn({
    required Widget left,
    required Widget center,
    required Widget right,
    double spacing = 16,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
  }) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Expanded(child: left),
        SizedBox(width: spacing),
        Expanded(child: center),
        SizedBox(width: spacing),
        Expanded(child: right),
      ],
    );
  }

  /// Stack overlay (bottom right)
  static Widget badge({
    required Widget child,
    required Widget badge,
    Alignment alignment = Alignment.topRight,
    Offset offset = const Offset(-8, -8),
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: offset.dx,
          top: offset.dy,
          child: badge,
        ),
      ],
    );
  }
}

/// ============================================================================
/// TEXT UTILITIES
/// ============================================================================

/// Text manipulation utilities
class TextUtils {
  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Truncate text with ellipsis
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Format currency
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }

  /// Format phone number
  static String formatPhoneNumber(String phone) {
    // Format as (XXX) XXX-XXXX
    String cleaned = phone.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length != 10) return phone;
    return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
  }

  /// Format date
  static String formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }

  /// Format time
  static String formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}

/// ============================================================================
/// FORM HELPERS
/// ============================================================================

/// Form validation and helpers
class FormValidator {
  /// Validate email
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) return 'Email is required';
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!emailRegex.hasMatch(value ?? '')) return 'Enter a valid email';
    return null;
  }

  /// Validate password
  static String? validatePassword(String? value) {
    if (value?.isEmpty ?? true) return 'Password is required';
    if ((value?.length ?? 0) < 8)
      return 'Password must be at least 8 characters';
    return null;
  }

  /// Validate phone
  static String? validatePhone(String? value) {
    if (value?.isEmpty ?? true) return 'Phone is required';
    if ((value?.length ?? 0) < 10) return 'Enter a valid phone number';
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value?.isEmpty ?? true)
      return '${fieldName ?? 'This field'} is required';
    return null;
  }

  /// Validate minimum length
  static String? validateMinLength(String? value, int minLength) {
    if ((value?.length ?? 0) < minLength) {
      return 'Minimum $minLength characters required';
    }
    return null;
  }
}

/// ============================================================================
/// DIALOG & SHEET HELPERS
/// ============================================================================

/// Dialog and bottom sheet helpers
class DialogHelper {
  /// Show simple alert dialog
  static Future<void> showAlert(
    BuildContext context, {
    required String title,
    required String message,
    String actionLabel = 'OK',
  }) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }

  /// Show confirmation dialog
  static Future<bool> showConfirm(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
  }) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ).then((value) => value ?? false);
  }

  /// Show snackbar
  static void showSnackbar(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }
}
