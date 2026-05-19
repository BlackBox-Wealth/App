import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

/// Implementation of auth repository
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AuthResponse>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String captchaToken,
  }) async {
    try {
      final result = await remoteDataSource.register(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        captchaToken: captchaToken,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> sendPhoneOtp({
    required String phone,
  }) async {
    try {
      final result = await remoteDataSource.sendPhoneOtp(phone: phone);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> verifyPhone({
    required String phone,
    required String otp,
  }) async {
    try {
      final result = await remoteDataSource.verifyPhone(phone: phone, otp: otp);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> sendEmailOtp({
    required String email,
  }) async {
    try {
      final result = await remoteDataSource.sendEmailOtp(email: email);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> sendPhoneOtpForRegistration({
    required String phone,
  }) async {
    try {
      final result = await remoteDataSource.sendPhoneOtpForRegistration(
        phone: phone,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> verifyEmailOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final result = await remoteDataSource.verifyEmailOtp(email: email, otp: otp);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
    required String captchaToken,
  }) async {
    try {
      final result = await remoteDataSource.completeRegistration(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        emailOtp: emailOtp,
        phoneOtp: phoneOtp,
        captchaToken: captchaToken,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
    required String captchaToken,
  }) async {
    try {
      final result = await remoteDataSource.login(
        email: email,
        password: password,
        captchaToken: captchaToken,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> refresh({String? refreshToken}) async {
    try {
      final result = await remoteDataSource.refresh(refreshToken: refreshToken);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final result = await remoteDataSource.getCurrentUser();
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> sendOtp() async {
    try {
      final result = await remoteDataSource.sendOtp();
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> verifyOtp({required String otp}) async {
    try {
      final result = await remoteDataSource.verifyOtp(otp: otp);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> reportUnauthorizedLogin() async {
    try {
      await remoteDataSource.reportUnauthorizedLogin();
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> updateRecoveryInfo(
    ProfileUpdateRequest request,
  ) async {
    try {
      await remoteDataSource.updateRecoveryInfo(request.toJson());
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> sendRecoveryOtp(
    ProfileUpdateRequest request,
  ) async {
    try {
      await remoteDataSource.sendRecoveryOtp(request.toJson());
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> verifyAndUpdateRecoveryInfo({
    String? recoveryEmail,
    String? recoveryPhone,
    String? emailOtp,
    String? phoneOtp,
  }) async {
    try {
      await remoteDataSource.verifyAndUpdateRecoveryInfo(
        recoveryEmail: recoveryEmail,
        recoveryPhone: recoveryPhone,
        emailOtp: emailOtp,
        phoneOtp: phoneOtp,
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> requestPasswordReset({
    required String email,
  }) async {
    try {
      await remoteDataSource.requestPasswordReset(email: email);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      await remoteDataSource.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile(
    ProfileUpdateRequest request,
  ) async {
    try {
      await remoteDataSource.updateProfile(request.toJson());
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<SessionInfo>>> getActiveSessions() async {
    try {
      final result = await remoteDataSource.getActiveSessions();
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> revokeAllSessions() async {
    try {
      await remoteDataSource.revokeAllSessions();
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> revokeSession({required String sessionId}) async {
    try {
      await remoteDataSource.revokeSession(sessionId: sessionId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  /// Map DioException to Failure
  Failure _mapDioExceptionToFailure(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return NetworkFailure(
        message: 'Connection timeout',
        code: 'TIMEOUT',
        originalError: e,
      );
    }

    if (e.response?.statusCode == 401) {
      return AuthenticationFailure(
        message: e.response?.data['message'] ?? 'Authentication failed',
        code: 'AUTH_FAILED',
        originalError: e,
      );
    }

    if (e.response?.statusCode == 403) {
      return AuthorizationFailure(
        message: e.response?.data['message'] ?? 'Authorization denied',
        code: 'AUTHZ_DENIED',
        originalError: e,
      );
    }

    if (e.response?.statusCode != null) {
      return ServerFailure(
        message:
            e.response?.data['message'] ??
            'Server error: ${e.response?.statusCode}',
        code: '${e.response?.statusCode}',
        originalError: e,
      );
    }

    return NetworkFailure(
      message: e.message ?? 'Network error',
      originalError: e,
    );
  }
}
