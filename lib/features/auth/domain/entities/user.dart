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
  });

  /// Create a copy with modified fields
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
  final String? otpDebug; // Only in debug mode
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
  String toString() {
    return 'OtpResponse(message: $message, phone: $phone, email: $email, verified: $verified)';
  }
}
