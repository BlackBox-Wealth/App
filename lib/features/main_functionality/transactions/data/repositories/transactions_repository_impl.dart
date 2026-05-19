import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../models/transaction_model.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transactions_repository.dart';
import '../datasources/transactions_remote_datasource.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  final TransactionsRemoteDataSource remoteDataSource;

  TransactionsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Transaction>> createTransaction({
    required String accountId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    String? toAccountId,
  }) async {
    try {
      final result = await remoteDataSource.createTransaction(
        accountId: accountId,
        amount: amount,
        transactionType: transactionType,
        category: category,
        description: description,
        toAccountId: toAccountId,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    int? days,
    int limit = 50,
    int skip = 0,
  }) async {
    try {
      final result = await remoteDataSource.getTransactions(
        accountId: accountId,
        category: category,
        days: days,
        limit: limit,
        skip: skip,
      );
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis({
    int months = 3,
  }) async {
    try {
      final result = await remoteDataSource.getSpendingAnalysis(months: months);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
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
    if (e.response?.statusCode != null) {
      return ServerFailure(
        message:
            e.response?.data['message'] ??
            'Server error: ${e.response?.statusCode}',
        statusCode: e.response?.statusCode,
        originalError: e,
      );
    }
    return NetworkFailure(
      message: e.message ?? 'Network error',
      originalError: e,
    );
  }
}
