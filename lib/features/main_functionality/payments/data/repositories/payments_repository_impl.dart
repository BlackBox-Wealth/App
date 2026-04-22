import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/core/utils/result.dart' hide Failure;
import 'package:secure_wealth_guardian/features/main_functionality/payments/data/models/payment_model.dart';
import '../../domain/entities/payment.dart';
import '../../domain/repositories/payments_repository.dart';
import '../datasources/payments_remote_datasource.dart';

/// Implementation of payments repository
class PaymentsRepositoryImpl implements PaymentsRepository {
  final PaymentsRemoteDataSource remoteDataSource;

  PaymentsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String accountId,
    required String recipientBank,
    required String recipientAccount,
    required String recipientName,
    required double amount,
    required String description,
  }) async {
    try {
      final result = await remoteDataSource.initiatePayment(
        accountId: accountId,
        recipientBank: recipientBank,
        recipientAccount: recipientAccount,
        recipientName: recipientName,
        amount: amount,
        description: description,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Payment>> verifyPayment({
    required String requestId,
    required String otp,
  }) async {
    try {
      final result = await remoteDataSource.verifyPayment(
        requestId: requestId,
        otp: otp,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Payment>>> getPayments({
    String? accountId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final result = await remoteDataSource.getPayments(
        accountId: accountId,
        status: status,
        startDate: startDate,
        endDate: endDate,
      );
      return Right(result.map((model) => model.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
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
