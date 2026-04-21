import '../../../../core/network/http_client.dart';
import '../models/user_model.dart';

/// Abstract interface for auth remote data source
abstract class AuthRemoteDataSource {
  /// Register a new customer
  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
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

  /// Complete secure registration with email and phone OTPs
  Future<AuthResponseModel> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
  });

  /// Login with email and password
  Future<AuthResponseModel> login({
    required String email,
    required String password,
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
  }) async {
    return await _httpClient.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'full_name': fullName,
        'phone': phone,
        'role': 'customer',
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
  Future<AuthResponseModel> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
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
      },
      fromJson: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    return await _httpClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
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
}
