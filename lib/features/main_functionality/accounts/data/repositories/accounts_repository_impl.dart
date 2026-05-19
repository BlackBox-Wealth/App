import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/data/models/account_model.dart';
import '../../domain/entities/account.dart';
import '../../domain/repositories/accounts_repository.dart';
import '../datasources/accounts_remote_datasource.dart';

/// Implementation of accounts repository
class AccountsRepositoryImpl implements AccountsRepository {
  final AccountsRemoteDataSource remoteDataSource;

  AccountsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Account>> createAccount({
    required String accountType,
    required String bankName,
    required String currency,
    required double initialDeposit,
  }) async {
    try {
      final result = await remoteDataSource.createAccount(
        accountType: accountType,
        bankName: bankName,
        currency: currency,
        initialDeposit: initialDeposit,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Account>>> getAccounts() async {
    try {
      final result = await remoteDataSource.getAccounts();
      return Right(result.map((model) => model.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Account>> getAccount(String accountId) async {
    try {
      final result = await remoteDataSource.getAccount(accountId);
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Account>> linkExternalAccount({
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  }) async {
    try {
      final result = await remoteDataSource.linkExternalAccount(
        bankName: bankName,
        accountNumber: accountNumber,
        ifscCode: ifscCode,
        accountHolderName: accountHolderName,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount(String accountId) async {
    try {
      await remoteDataSource.deleteAccount(accountId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, String>> freezeAccount(String accountId) async {
    try {
      final result = await remoteDataSource.freezeAccount(accountId);
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, String>> unfreezeAccount(String accountId) async {
    try {
      final result = await remoteDataSource.unfreezeAccount(accountId);
      return Right(result);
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
