import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../../domain/entities/budget.dart';
import '../../domain/repositories/budgets_repository.dart';
import '../datasources/budgets_remote_datasource.dart';

class BudgetsRepositoryImpl implements BudgetsRepository {
  final BudgetsRemoteDataSource remoteDataSource;

  BudgetsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Budget>>> getBudgets() async {
    try {
      final result = await remoteDataSource.getBudgets();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Budget>> setBudget({
    required String category,
    required double amountLimit,
    required String period,
  }) async {
    try {
      final result = await remoteDataSource.setBudget(
        category: category,
        amountLimit: amountLimit,
        period: period,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBudget(String budgetId) async {
    try {
      await remoteDataSource.deleteBudget(budgetId);
      return const Right(null);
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
          message: 'Connection timeout', code: 'TIMEOUT', originalError: e);
    }
    if (e.response?.statusCode == 401) {
      return AuthenticationFailure(
          message: e.response?.data['message'] ?? 'Authentication failed',
          originalError: e);
    }
    if (e.response?.statusCode == 403) {
      return AuthorizationFailure(
          message: e.response?.data['message'] ?? 'Authorization denied',
          originalError: e);
    }
    return ServerFailure(
      message: e.response?.data['message'] ??
          'Server error: ${e.response?.statusCode}',
      code: '${e.response?.statusCode}',
      originalError: e,
    );
  }
}
