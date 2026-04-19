/// Dart and Flutter extension utilities for cleaner code
import 'package:flutter/material.dart';
import 'dart:math';

// ==================== String Extensions ====================

extension StringExtensions on String {
  /// Check if string is empty or whitespace
  bool get isEmpty => trim().isEmpty;

  /// Check if string has content
  bool get isNotEmpty => trim().isNotEmpty;

  /// Capitalize first letter
  String get capitalize =>
      isNotEmpty ? '${this[0].toUpperCase()}${substring(1)}' : '';

  /// Validate email format
  bool get isValidEmail {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    return emailRegex.hasMatch(this);
  }

  /// Validate phone number (Indian format)
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^[6-9]\d{9}$');
    return phoneRegex.hasMatch(replaceAll(RegExp(r'\D'), ''));
  }

  /// Validate strong password
  bool get isStrongPassword {
    return length >= 8 &&
        contains(RegExp(r'[A-Z]')) &&
        contains(RegExp(r'[a-z]')) &&
        contains(RegExp(r'[0-9]')) &&
        contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  }

  /// Format phone number to Indian format
  String get formatPhone {
    final digits = replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      return '+91 ${digits.substring(0, 4)} ${digits.substring(4, 7)} ${digits.substring(7)}';
    }
    return this;
  }

  /// Format currency to INR
  String get formatCurrency {
    try {
      final amount = double.parse(replaceAll(RegExp(r'[^0-9.]'), ''));
      return '₹${amount.toStringAsFixed(2)}';
    } catch (e) {
      return this;
    }
  }

  /// Remove special characters and keep only alphanumeric
  String get sanitize => replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');

  /// Truncate string with ellipsis
  String truncate(int length, {String ellipsis = '...'}) {
    if (this.length <= length) return this;
    return '${substring(0, length - ellipsis.length)}$ellipsis';
  }
}

// ==================== Int Extensions ====================

extension IntExtensions on int {
  /// Convert to currency string
  String get toCurrency => '₹$this';

  /// Format number with commas
  String get formatNumber => toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (Match m) => ',',
      );

  /// Convert to duration
  Duration get toDuration => Duration(seconds: this);

  /// Check if number is even
  bool get isEven => this % 2 == 0;

  /// Check if number is odd
  bool get isOdd => this % 2 != 0;
}

// ==================== Double Extensions ====================

extension DoubleExtensions on double {
  /// Convert to currency string
  String get toCurrency => '₹${toStringAsFixed(2)}';

  /// Format with 2 decimal places
  String get format2Decimal => toStringAsFixed(2);

  /// Format with 4 decimal places
  String get format4Decimal => toStringAsFixed(4);

  /// Convert to percentage
  String get toPercentage => '${(this * 100).toStringAsFixed(1)}%';

  /// Round to decimal places
  double roundToDecimal(int decimals) {
    final factor = pow(10.0, decimals).toInt();
    return (this * factor).round() / factor;
  }
}

// ==================== DateTime Extensions ====================

extension DateTimeExtensions on DateTime {
  /// Format date as dd/MM/yyyy
  String get formatDate => '$day/$month/$year';

  /// Format date as yyyy-MM-dd
  String get formatISO => '$year-$month-$day';

  /// Format date and time
  String get formatDateTime =>
      '$formatDate ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Get time ago string (e.g., "2 hours ago")
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}

// ==================== BuildContext Extensions ====================

extension BuildContextExtensions on BuildContext {
  /// Get screen width
  double get width => MediaQuery.of(this).size.width;

  /// Get screen height
  double get height => MediaQuery.of(this).size.height;

  /// Get device padding (safe area)
  EdgeInsets get padding => MediaQuery.of(this).padding;

  /// Check if device is in landscape
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Check if device is in portrait
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// Check if device is tablet
  bool get isTablet => width > 600;

  /// Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Get color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get scaffold messenger
  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  /// Show snackbar
  void showSnackbar(String message,
      {Duration duration = const Duration(seconds: 2)}) {
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
      ),
    );
  }

  /// Push to named route
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  /// Pop current route
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
}

// ==================== List Extensions ====================

extension ListExtensions<T> on List<T> {
  /// Add if condition is true
  void addIf(bool condition, T value) {
    if (condition) add(value);
  }

  /// Add all if condition is true
  void addAllIf(bool condition, Iterable<T> values) {
    if (condition) addAll(values);
  }

  /// Get first or default
  T? getFirstOrNull() => isNotEmpty ? first : null;

  /// Get last or default
  T? getLastOrNull() => isNotEmpty ? last : null;

  /// Get at index or default
  T? getAtOrNull(int index) =>
      index >= 0 && index < length ? this[index] : null;
}

// ==================== Map Extensions ====================

extension MapExtensions<K, V> on Map<K, V> {
  /// Check if key exists and value is not null
  bool containsKeyAndValue(K key) => containsKey(key) && this[key] != null;

  /// Get value or default
  V? getOrNull(K key) => containsKey(key) ? this[key] : null;

  /// Get value or throw exception
  V getOrThrow(K key, String message) {
    if (!containsKey(key)) throw Exception(message);
    return this[key]!;
  }
}

// ==================== Duration Extensions ====================

extension DurationExtensions on Duration {
  /// Format duration as HH:mm:ss
  String get formatted {
    final hours = inHours;
    final minutes = inMinutes.remainder(60);
    final seconds = inSeconds.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Format duration as readable string
  String get readableString {
    if (inDays > 0) return '$inDays day${inDays > 1 ? 's' : ''}';
    if (inHours > 0) return '$inHours hour${inHours > 1 ? 's' : ''}';
    if (inMinutes > 0) return '$inMinutes minute${inMinutes > 1 ? 's' : ''}';
    if (inSeconds > 0) return '$inSeconds second${inSeconds > 1 ? 's' : ''}';
    return 'Instant';
  }
}
