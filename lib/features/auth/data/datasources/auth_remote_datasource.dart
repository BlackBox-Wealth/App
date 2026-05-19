import '../../../../core/network/http_client.dart';
import '../../../auth/domain/entities/user.dart';
import '../models/user_model.dart';

/// Abstract interface for auth remote data source
abstract class AuthRemoteDataSource {
  /// Register a new customer
  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String captchaToken,
  });

  /// Send phone OTP for SIM binding verification
  Future<OtpResponseModel> sendPhoneOtp({required String phone});

  /// Verify phone with OTP
  Future<OtpResponseModel> verifyPhone({
    required String phone,
    required String otp,
  });

  /// Send email OTP for registration
  Future<OtpResponseModel> sendEmailOtp({required String email});

  /// Send phone OTP for registration
  Future<OtpResponseModel> sendPhoneOtpForRegistration({required String phone});

  /// Verify email OTP during registration
  Future<OtpResponseModel> verifyEmailOtp({
    required String email,
    required String otp,
  });

  /// Complete secure registration with email and phone OTPs
  Future<AuthResponseModel> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
    required String captchaToken,
  });

  /// Login with email and password
  Future<AuthResponseModel> login({
    required String email,
    required String password,
    required String captchaToken,
  });

  /// Refresh access token
  Future<AuthResponseModel> refresh({String? refreshToken});

  /// Logout (clears cookies)
  Future<void> logout();

  /// Get currently authenticated user
  Future<UserModel> getCurrentUser();

  /// Send OTP for authenticated customer
  Future<OtpResponseModel> sendOtp();

  /// Verify OTP for authenticated customer
  Future<OtpResponseModel> verifyOtp({required String otp});

  /// Report unauthorized login
  Future<String> reportUnauthorizedLogin();

  /// Update recovery info
  Future<String> updateRecoveryInfo(Map<String, dynamic> data);

  /// Send OTP to recovery contacts
  Future<String> sendRecoveryOtp(Map<String, dynamic> data);

  /// Verify and update recovery info
  Future<String> verifyAndUpdateRecoveryInfo({
    String? recoveryEmail,
    String? recoveryPhone,
    String? emailOtp,
    String? phoneOtp,
  });

  /// Request password reset
  Future<String> requestPasswordReset({required String email});

  /// Reset password with OTP
  Future<String> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });

  /// Update profile
  Future<String> updateProfile(Map<String, dynamic> data);

  /// Get active sessions
  Future<List<SessionInfo>> getActiveSessions();

  /// Revoke all sessions except current
  Future<String> revokeAllSessions();

  /// Revoke specific session
  Future<String> revokeSession({required String sessionId});
}

/// Implementation of auth remote data source
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient _httpClient;

  AuthRemoteDataSourceImpl(this._httpClient);

  @override
  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String captchaToken,
  }) async {
    return await _httpClient.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'full_name': fullName,
        'phone': phone,
        'role': 'customer',
        'captcha_token': captchaToken,
      },
      fromJson: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> sendPhoneOtp({required String phone}) async {
    return await _httpClient.post(
      '/auth/send-phone-otp',
      data: {'phone': phone},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> verifyPhone({
    required String phone,
    required String otp,
  }) async {
    return await _httpClient.post(
      '/auth/verify-phone',
      data: {'phone': phone, 'otp': otp},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> sendEmailOtp({required String email}) async {
    return await _httpClient.post(
      '/auth/register/send-email-otp',
      queryParameters: {'email': email},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> sendPhoneOtpForRegistration({
    required String phone,
  }) async {
    return await _httpClient.post(
      '/auth/register/send-phone-otp',
      queryParameters: {'phone': phone},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> verifyEmailOtp({
    required String email,
    required String otp,
  }) async {
    return await _httpClient.post(
      '/auth/register/verify-email-otp',
      queryParameters: {'email': email, 'otp': otp},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<AuthResponseModel> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
    required String captchaToken,
  }) async {
    return await _httpClient.post(
      '/auth/register/complete',
      data: {
        'email': email,
        'password': password,
        'full_name': fullName,
        'phone': phone,
        'email_otp': emailOtp,
        'phone_otp': phoneOtp,
        'captcha_token': captchaToken,
      },
      fromJson: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
    required String captchaToken,
  }) async {
    return await _httpClient.post(
      '/auth/login',
      data: {'email': email, 'password': password, 'captcha_token': captchaToken},
      fromJson: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<AuthResponseModel> refresh({String? refreshToken}) async {
    return await _httpClient.post(
      '/auth/refresh',
      data: refreshToken != null ? {'refresh_token': refreshToken} : null,
      fromJson: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<void> logout() async {
    await _httpClient.post('/auth/logout', fromJson: (data) => data);
  }

  @override
  Future<UserModel> getCurrentUser() async {
    return await _httpClient.get(
      '/auth/me',
      fromJson: (data) => UserModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> sendOtp() async {
    return await _httpClient.post(
      '/auth/send-otp',
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<OtpResponseModel> verifyOtp({required String otp}) async {
    return await _httpClient.post(
      '/auth/verify-otp',
      queryParameters: {'otp': otp},
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<String> reportUnauthorizedLogin() async {
    return await _httpClient.post(
      '/auth/security/report',
      fromJson: (data) => data.toString(),
    );
  }

  @override
  Future<String> updateRecoveryInfo(Map<String, dynamic> data) async {
    return await _httpClient.put(
      '/auth/recovery-info',
      data: data,
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<String> sendRecoveryOtp(Map<String, dynamic> data) async {
    return await _httpClient.post(
      '/auth/recovery-info/send-otp',
      data: data,
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<String> verifyAndUpdateRecoveryInfo({
    String? recoveryEmail,
    String? recoveryPhone,
    String? emailOtp,
    String? phoneOtp,
  }) async {
    return await _httpClient.post(
      '/auth/recovery-info/verify-and-update',
      queryParameters: {
        if (recoveryEmail != null) 'recovery_email': recoveryEmail,
        if (recoveryPhone != null) 'recovery_phone': recoveryPhone,
        if (emailOtp != null) 'email_otp': emailOtp,
        if (phoneOtp != null) 'phone_otp': phoneOtp,
      },
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<String> requestPasswordReset({required String email}) async {
    return await _httpClient.post(
      '/auth/request-password-reset',
      data: {'email': email},
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<String> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    return await _httpClient.post(
      '/auth/reset-password',
      data: {'email': email, 'otp': otp, 'new_password': newPassword},
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<String> updateProfile(Map<String, dynamic> data) async {
    return await _httpClient.put(
      '/auth/profile',
      data: data,
      fromJson: (d) => d.toString(),
    );
  }

  @override
  Future<List<SessionInfo>> getActiveSessions() async {
    final list = await _httpClient.get<List<dynamic>>(
      '/sessions/',
      fromJson: (data) => data as List<dynamic>,
    );
    return list.map((e) {
      final d = e['device_info'] as Map<String, dynamic>? ?? {};
      return SessionInfo(
        sessionId: e['session_id'] as String,
        deviceInfo: SessionDeviceInfo(
          browser: d['browser'] as String?,
          os: d['os'] as String?,
          deviceType: d['device_type'] as String?,
        ),
        ipAddress: e['ip_address'] as String?,
        createdAt: e['created_at'] as String?,
        lastActive: e['last_active'] as String?,
        isActive: e['is_active'] as bool? ?? true,
        isCurrent: e['is_current'] as bool? ?? false,
      );
    }).toList();
  }

  @override
  Future<String> revokeAllSessions() async {
    return await _httpClient.delete(
      '/sessions/',
      fromJson: (data) => data.toString(),
    );
  }

  @override
  Future<String> revokeSession({required String sessionId}) async {
    return await _httpClient.delete(
      '/sessions/$sessionId',
      fromJson: (data) => data.toString(),
    );
  }
}
