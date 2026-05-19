import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../../domain/entities/payment.dart';
import '../../domain/repositories/payments_repository.dart';
import '../datasources/payments_remote_datasource.dart';

class PaymentsRepositoryImpl implements PaymentsRepository {
  final PaymentsRemoteDataSource remoteDataSource;

  PaymentsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String fromAccountId,
    String? toAccountNumber,
    String? toVpa,
    required double amount,
    String description = '',
    String otpChannel = 'email',
  }) async {
    try {
      final result = await remoteDataSource.initiatePayment(
        fromAccountId: fromAccountId,
        toAccountNumber: toAccountNumber,
        toVpa: toVpa,
        amount: amount,
        description: description,
        otpChannel: otpChannel,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Payment>> verifyPayment({
    required String paymentId,
    required String otp,
  }) async {
    try {
      final result = await remoteDataSource.verifyPayment(
        paymentId: paymentId,
        otp: otp,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, String>> resendPaymentOtp({
    required String paymentId,
    String otpChannel = 'email',
  }) async {
    try {
      final result = await remoteDataSource.resendPaymentOtp(
        paymentId: paymentId,
        otpChannel: otpChannel,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Payment>>> getPayments() async {
    try {
      final result = await remoteDataSource.getPayments();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Payment>> getPayment(String paymentId) async {
    try {
      final result = await remoteDataSource.getPayment(paymentId);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, PaymentQr>> generatePaymentQr({
    required double amount,
    String? description,
  }) async {
    try {
      final result = await remoteDataSource.generatePaymentQr(
        amount: amount,
        description: description,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  Failure _mapError(DioException e) {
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
        originalError: e,
      );
    }
    if (e.response?.statusCode == 403) {
      return AuthorizationFailure(
        message: e.response?.data['message'] ?? 'Authorization denied',
        originalError: e,
      );
    }
    return ServerFailure(
      message: e.response?.data['message'] ?? 'Server error',
      statusCode: e.response?.statusCode,
      originalError: e,
    );
  }
}
