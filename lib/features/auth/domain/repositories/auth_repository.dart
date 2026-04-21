import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import '../entities/user.dart';

/// Abstract repository for auth operations
abstract class AuthRepository {
  /// Register a new customer
  Future<Either<Failure, AuthResponse>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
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

  /// Complete registration with both OTPs
  Future<Either<Failure, AuthResponse>> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
  });

  /// Login with credentials
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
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
}
