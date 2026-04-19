/// Input validation utilities for forms and data validation
class Validator {
  /// Validate email address
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(value)) {
      return 'Invalid email address';
    }
    return null;
  }

  /// Validate phone number (10 digits)
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 10) {
      return 'Phone number must be 10 digits';
    }
    if (!digits.startsWith(RegExp(r'[6-9]'))) {
      return 'Phone number must start with 6-9';
    }
    return null;
  }

  /// Validate password strength
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain number';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain special character';
    }
    return null;
  }

  /// Validate PIN (numeric, specific length)
  static String? validatePin(String? value, {int length = 4}) {
    if (value == null || value.isEmpty) {
      return 'PIN is required';
    }
    if (value.length != length) {
      return 'PIN must be $length digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'PIN must contain only numbers';
    }
    return null;
  }

  /// Validate MPIN (numeric, 4-6 digits)
  static String? validateMPin(String? value) {
    if (value == null || value.isEmpty) {
      return 'MPIN is required';
    }
    if (value.length < 4 || value.length > 6) {
      return 'MPIN must be 4-6 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'MPIN must contain only numbers';
    }
    return null;
  }

  /// Validate OTP (6 digits)
  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    if (value.length != 6) {
      return 'OTP must be 6 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'OTP must contain only numbers';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }

  /// Validate minimum length
  static String? validateMinLength(String? value, int minLength,
      {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    if (value.length < minLength) {
      return '${fieldName ?? 'This field'} must be at least $minLength characters';
    }
    return null;
  }

  /// Validate maximum length
  static String? validateMaxLength(String? value, int maxLength,
      {String? fieldName}) {
    if (value != null && value.length > maxLength) {
      return '${fieldName ?? 'This field'} must not exceed $maxLength characters';
    }
    return null;
  }

  /// Validate amount (currency)
  static String? validateAmount(String? value,
      {double minAmount = 0, double? maxAmount}) {
    if (value == null || value.isEmpty) {
      return 'Amount is required';
    }
    try {
      final amount = double.parse(value.replaceAll(RegExp(r'[^0-9.]'), ''));
      if (amount < minAmount) {
        return 'Minimum amount is ₹$minAmount';
      }
      if (maxAmount != null && amount > maxAmount) {
        return 'Maximum amount is ₹$maxAmount';
      }
      return null;
    } catch (e) {
      return 'Invalid amount';
    }
  }

  /// Validate account number
  static String? validateAccountNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Account number is required';
    }
    if (value.length < 9 || value.length > 18) {
      return 'Invalid account number';
    }
    return null;
  }

  /// Validate IFSC code
  static String? validateIfscCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'IFSC code is required';
    }
    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value.toUpperCase())) {
      return 'Invalid IFSC code format';
    }
    return null;
  }

  /// Validate PAN
  static String? validatePan(String? value) {
    if (value == null || value.isEmpty) {
      return 'PAN is required';
    }
    if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(value.toUpperCase())) {
      return 'Invalid PAN format';
    }
    return null;
  }

  /// Validate Aadhar
  static String? validateAadhar(String? value) {
    if (value == null || value.isEmpty) {
      return 'Aadhar is required';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 12) {
      return 'Aadhar must be 12 digits';
    }
    return null;
  }

  /// Validate URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL is required';
    }
    if (!RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    ).hasMatch(value)) {
      return 'Invalid URL';
    }
    return null;
  }

  /// Validate date (DD/MM/YYYY)
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Date is required';
    }
    try {
      final parts = value.split('/');
      if (parts.length != 3) return 'Invalid date format (DD/MM/YYYY)';

      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      if (day < 1 || day > 31 || month < 1 || month > 12 || year < 1900) {
        return 'Invalid date';
      }

      DateTime.parse('$year-$month-$day');
      return null;
    } catch (e) {
      return 'Invalid date format';
    }
  }

  /// Validate age
  static String? validateAge(String? dateString, {int minAge = 18}) {
    if (dateString == null || dateString.isEmpty) {
      return 'Date of birth is required';
    }
    try {
      final date = DateTime.parse(dateString);
      final today = DateTime.now();
      var age = today.year - date.year;

      if (today.month < date.month ||
          (today.month == date.month && today.day < date.day)) {
        age--;
      }

      if (age < minAge) {
        return 'You must be at least $minAge years old';
      }
      return null;
    } catch (e) {
      return 'Invalid date format';
    }
  }

  /// Validate JSON
  static String? validateJson(String? value) {
    if (value == null || value.isEmpty) {
      return 'JSON is required';
    }
    try {
      // Simple JSON validation - actual parsing would be better
      if (!value.trim().startsWith('{') && !value.trim().startsWith('[')) {
        return 'Invalid JSON format';
      }
      return null;
    } catch (e) {
      return 'Invalid JSON';
    }
  }

  /// Validate checkbox (must be true)
  static String? validateCheckbox(bool? value, {String? fieldName}) {
    if (value != true) {
      return '${fieldName ?? 'This field'} must be accepted';
    }
    return null;
  }

  /// Validate matching fields (e.g., password confirmation)
  static String? validateMatch(String? value, String? otherValue,
      {String? fieldName}) {
    if (value == null || otherValue == null || value != otherValue) {
      return '${fieldName ?? 'Fields'} do not match';
    }
    return null;
  }

  /// Validate card number (Luhn algorithm)
  static String? validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Card number is required';
    }

    final cardNumber = value.replaceAll(RegExp(r'\s'), '');
    if (!RegExp(r'^[0-9]{13,19}$').hasMatch(cardNumber)) {
      return 'Invalid card number';
    }

    // Luhn algorithm
    int sum = 0;
    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);
      if ((cardNumber.length - i) % 2 == 0) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }
      sum += digit;
    }

    if (sum % 10 != 0) {
      return 'Invalid card number';
    }

    return null;
  }

  /// Validate CVV
  static String? validateCvv(String? value) {
    if (value == null || value.isEmpty) {
      return 'CVV is required';
    }
    if (!RegExp(r'^[0-9]{3,4}$').hasMatch(value)) {
      return 'CVV must be 3-4 digits';
    }
    return null;
  }
}
