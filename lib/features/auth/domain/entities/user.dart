/// Domain entity for User
class User {
  final String id;
  final String email;
  final String fullName;
  final String phone;
  final String role;
  final String kycStatus;
  final bool isActive;
  final DateTime createdAt;
  final String? avatarUrl;
  final String? recoveryEmail;
  final String? recoveryPhone;
  final bool? isFirstTimeInvestor;
  final bool? isNewUser;
  final String? language;
  final String? themeMode;
  final Map<String, dynamic>? accessibility;

  const User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.kycStatus,
    required this.isActive,
    required this.createdAt,
    this.avatarUrl,
    this.recoveryEmail,
    this.recoveryPhone,
    this.isFirstTimeInvestor,
    this.isNewUser,
    this.language,
    this.themeMode,
    this.accessibility,
  });

  User copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phone,
    String? role,
    String? kycStatus,
    bool? isActive,
    DateTime? createdAt,
    String? avatarUrl,
    String? recoveryEmail,
    String? recoveryPhone,
    bool? isFirstTimeInvestor,
    bool? isNewUser,
    String? language,
    String? themeMode,
    Map<String, dynamic>? accessibility,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      kycStatus: kycStatus ?? this.kycStatus,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      recoveryEmail: recoveryEmail ?? this.recoveryEmail,
      recoveryPhone: recoveryPhone ?? this.recoveryPhone,
      isFirstTimeInvestor: isFirstTimeInvestor ?? this.isFirstTimeInvestor,
      isNewUser: isNewUser ?? this.isNewUser,
      language: language ?? this.language,
      themeMode: themeMode ?? this.themeMode,
      accessibility: accessibility ?? this.accessibility,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, fullName: $fullName, phone: $phone, role: $role, '
        'kycStatus: $kycStatus, isActive: $isActive, createdAt: $createdAt, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email &&
          fullName == other.fullName &&
          phone == other.phone &&
          role == other.role &&
          kycStatus == other.kycStatus &&
          isActive == other.isActive &&
          createdAt == other.createdAt &&
          avatarUrl == other.avatarUrl;

  @override
  int get hashCode =>
      id.hashCode ^
      email.hashCode ^
      fullName.hashCode ^
      phone.hashCode ^
      role.hashCode ^
      kycStatus.hashCode ^
      isActive.hashCode ^
      createdAt.hashCode ^
      avatarUrl.hashCode;
}

/// Domain entity for Auth Response (contains user and tokens)
class AuthResponse {
  final User user;
  final String? accessToken;
  final String? refreshToken;
  final String message;

  const AuthResponse({
    required this.user,
    this.accessToken,
    this.refreshToken,
    required this.message,
  });

  @override
  String toString() {
    return 'AuthResponse(user: $user, message: $message)';
  }
}

/// Domain entity for OTP Response
class OtpResponse {
  final String message;
  final String? otpDebug;
  final String? phone;
  final String? email;
  final bool? verified;

  const OtpResponse({
    required this.message,
    this.otpDebug,
    this.phone,
    this.email,
    this.verified,
  });

  @override
  String toString() =>
      'OtpResponse(message: $message, phone: $phone, email: $email, verified: $verified)';
}

/// Domain entity for a user session
class SessionDeviceInfo {
  final String? browser;
  final String? os;
  final String? deviceType;

  const SessionDeviceInfo({this.browser, this.os, this.deviceType});
}

class SessionInfo {
  final String sessionId;
  final SessionDeviceInfo deviceInfo;
  final String? ipAddress;
  final String? createdAt;
  final String? lastActive;
  final bool isActive;
  final bool isCurrent;

  const SessionInfo({
    required this.sessionId,
    required this.deviceInfo,
    this.ipAddress,
    this.createdAt,
    this.lastActive,
    required this.isActive,
    required this.isCurrent,
  });
}

/// Shared request body for profile update and recovery info endpoints
class ProfileUpdateRequest {
  final String? fullName;
  final String? phone;
  final String? avatarUrl;
  final String? recoveryEmail;
  final String? recoveryPhone;
  final String? language;
  final String? themeMode;
  final Map<String, dynamic>? accessibility;
  final bool? isNewUser;

  const ProfileUpdateRequest({
    this.fullName,
    this.phone,
    this.avatarUrl,
    this.recoveryEmail,
    this.recoveryPhone,
    this.language,
    this.themeMode,
    this.accessibility,
    this.isNewUser,
  });

  Map<String, dynamic> toJson() => {
    if (fullName != null) 'full_name': fullName,
    if (phone != null) 'phone': phone,
    if (avatarUrl != null) 'avatar_url': avatarUrl,
    if (recoveryEmail != null) 'recovery_email': recoveryEmail,
    if (recoveryPhone != null) 'recovery_phone': recoveryPhone,
    if (language != null) 'language': language,
    if (themeMode != null) 'theme_mode': themeMode,
    if (accessibility != null) 'accessibility': accessibility,
    if (isNewUser != null) 'is_new_user': isNewUser,
  };
}
