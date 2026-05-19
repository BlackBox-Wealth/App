import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/user.dart';
// ignore: unused_import
export '../entities/user.dart' show ProfileUpdateRequest, SessionInfo, SessionDeviceInfo;

/// Abstract repository for auth operations
abstract class AuthRepository {
  /// Register a new customer
  Future<Either<Failure, AuthResponse>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String captchaToken,
  });

  /// Send phone OTP for SIM binding
  Future<Either<Failure, OtpResponse>> sendPhoneOtp({required String phone});

  /// Verify phone with OTP
  Future<Either<Failure, OtpResponse>> verifyPhone({
    required String phone,
    required String otp,
  });

  /// Send email OTP
  Future<Either<Failure, OtpResponse>> sendEmailOtp({required String email});

  /// Send phone OTP for registration
  Future<Either<Failure, OtpResponse>> sendPhoneOtpForRegistration({
    required String phone,
  });

  /// Verify email OTP during registration
  Future<Either<Failure, OtpResponse>> verifyEmailOtp({
    required String email,
    required String otp,
  });

  /// Complete registration with both OTPs
  Future<Either<Failure, AuthResponse>> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
    required String captchaToken,
  });

  /// Login with credentials
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
    required String captchaToken,
  });

  /// Refresh access token
  Future<Either<Failure, AuthResponse>> refresh({String? refreshToken});

  /// Logout
  Future<Either<Failure, void>> logout();

  /// Get current user
  Future<Either<Failure, User>> getCurrentUser();

  /// Send OTP to authenticated user
  Future<Either<Failure, OtpResponse>> sendOtp();

  /// Verify OTP for authenticated user
  Future<Either<Failure, OtpResponse>> verifyOtp({required String otp});

  /// Report unauthorized login — logs out and flags for review
  Future<Either<Failure, void>> reportUnauthorizedLogin();

  /// Update recovery info (PUT /auth/recovery-info)
  Future<Either<Failure, void>> updateRecoveryInfo(ProfileUpdateRequest request);

  /// Send OTP to recovery contacts
  Future<Either<Failure, void>> sendRecoveryOtp(ProfileUpdateRequest request);

  /// Verify OTPs and update recovery info
  Future<Either<Failure, void>> verifyAndUpdateRecoveryInfo({
    String? recoveryEmail,
    String? recoveryPhone,
    String? emailOtp,
    String? phoneOtp,
  });

  /// Request password reset — sends OTP to recovery email/phone
  Future<Either<Failure, void>> requestPasswordReset({required String email});

  /// Reset password with OTP verification
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });

  /// Update non-sensitive profile information
  Future<Either<Failure, void>> updateProfile(ProfileUpdateRequest request);

  /// Get all active sessions
  Future<Either<Failure, List<SessionInfo>>> getActiveSessions();

  /// Revoke all sessions except current
  Future<Either<Failure, void>> revokeAllSessions();

  /// Revoke a specific session
  Future<Either<Failure, void>> revokeSession({required String sessionId});
}
