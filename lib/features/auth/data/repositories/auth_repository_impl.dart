import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/core/utils/result.dart' hide Failure;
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
  }) async {
    try {
      final result = await remoteDataSource.register(
        email: email,
        password: password,
        fullName: fullName,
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
  Future<Either<Failure, AuthResponse>> completeRegistration({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String emailOtp,
    required String phoneOtp,
  }) async {
    try {
      final result = await remoteDataSource.completeRegistration(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        emailOtp: emailOtp,
        phoneOtp: phoneOtp,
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
  }) async {
    try {
      final result = await remoteDataSource.login(
        email: email,
        password: password,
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
