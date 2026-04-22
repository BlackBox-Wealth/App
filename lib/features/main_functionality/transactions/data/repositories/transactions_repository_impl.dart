import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/features/main_functionality/transactions/data/models/transaction_model.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transactions_repository.dart';
import '../datasources/transactions_remote_datasource.dart';

/// Implementation of transactions repository
class TransactionsRepositoryImpl implements TransactionsRepository {
  final TransactionsRemoteDataSource remoteDataSource;

  TransactionsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Transaction>> createTransaction({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required String description,
    required String category,
  }) async {
    try {
      final result = await remoteDataSource.createTransaction(
        fromAccountId: fromAccountId,
        toAccountId: toAccountId,
        amount: amount,
        description: description,
        category: category,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final result = await remoteDataSource.getTransactions(
        accountId: accountId,
        category: category,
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
  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis({
    required int periodMonths,
  }) async {
    try {
      final result = await remoteDataSource.getSpendingAnalysis(
        periodMonths: periodMonths,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Transaction>> getTransaction(
    String transactionId,
  ) async {
    try {
      final result = await remoteDataSource.getTransaction(transactionId);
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
