import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/core/network/http_client.dart';
import 'package:secure_wealth_guardian/core/utils/result.dart' hide Failure;
import 'package:secure_wealth_guardian/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

// HTTP Client provider
final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

// Auth Remote Data Source provider
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final httpClient = ref.watch(httpClientProvider);
  return AuthRemoteDataSourceImpl(httpClient);
});

// Auth Repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource: remoteDataSource);
});

/// State notifier for managing auth operations
class AuthNotifier extends AsyncNotifier<User?> {
  late AuthRepository _authRepository;

  @override
  Future<User?> build() async {
    _authRepository = ref.watch(authRepositoryProvider);
    // Try to get current user on app start
    final result = await _authRepository.getCurrentUser();
    return result.fold(
      (failure) => null, // If fails, user is not authenticated
      (user) => user,
    );
  }

  /// Register new user
  Future<Either<Failure, AuthResponse>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    final result = await _authRepository.register(
      email: email,
      password: password,
      fullName: fullName,
      phone: phone,
    );

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (authResponse) {
        state = AsyncValue.data(authResponse.user);
      },
    );

    return result;
  }

  /// Login user
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    final result = await _authRepository.login(
      email: email,
      password: password,
    );

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (authResponse) {
        state = AsyncValue.data(authResponse.user);
      },
    );

    return result;
  }

  /// Logout user
  Future<Either<Failure, void>> logout() async {
    final result = await _authRepository.logout();

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (_) {
        state = const AsyncValue.data(null);
      },
    );

    return result;
  }

  /// Send phone OTP
  Future<Either<Failure, OtpResponse>> sendPhoneOtp({
    required String phone,
  }) async {
    return await _authRepository.sendPhoneOtp(phone: phone);
  }

  /// Verify phone with OTP
  Future<Either<Failure, OtpResponse>> verifyPhone({
    required String phone,
    required String otp,
  }) async {
    return await _authRepository.verifyPhone(phone: phone, otp: otp);
  }

  /// Send email OTP
  Future<Either<Failure, OtpResponse>> sendEmailOtp({
    required String email,
  }) async {
    return await _authRepository.sendEmailOtp(email: email);
  }

  /// Send phone OTP for registration
  Future<Either<Failure, OtpResponse>> sendPhoneOtpForRegistration({
    required String phone,
  }) async {
    return await _authRepository.sendPhoneOtpForRegistration(phone: phone);
  }

  /// Complete registration with OTPs
  Future<Either<Failure, AuthResponse>> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
  }) async {
    final result = await _authRepository.completeRegistration(
      email: email,
      password: password,
      fullName: fullName,
      phone: phone,
      emailOtp: emailOtp,
      phoneOtp: phoneOtp,
    );

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (authResponse) {
        state = AsyncValue.data(authResponse.user);
      },
    );

    return result;
  }

  /// Refresh authentication token
  Future<Either<Failure, AuthResponse>> refresh({String? refreshToken}) async {
    final result = await _authRepository.refresh(refreshToken: refreshToken);

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (authResponse) {
        state = AsyncValue.data(authResponse.user);
      },
    );

    return result;
  }

  /// Send OTP to authenticated user
  Future<Either<Failure, OtpResponse>> sendOtp() async {
    return await _authRepository.sendOtp();
  }

  /// Verify OTP for authenticated user
  Future<Either<Failure, OtpResponse>> verifyOtp({required String otp}) async {
    return await _authRepository.verifyOtp(otp: otp);
  }
}

/// Provider for auth notifier
final authProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  () => AuthNotifier(),
);

/// Computed provider for checking if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.maybeWhen(data: (user) => user != null, orElse: () => false);
});

/// Computed provider for getting current user
final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.maybeWhen(data: (user) => user, orElse: () => null);
});
