import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../../domain/entities/investment.dart';
import '../../domain/entities/investment_goal.dart';
import '../../domain/entities/sip.dart';
import '../../domain/repositories/investments_repository.dart';
import '../datasources/investments_remote_datasource.dart';

class InvestmentsRepositoryImpl implements InvestmentsRepository {
  final InvestmentsRemoteDataSource remoteDataSource;

  InvestmentsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Investment>>> getInvestments() async {
    try {
      final result = await remoteDataSource.getInvestments();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Investment>> createInvestment({
    required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
  }) async {
    try {
      final result = await remoteDataSource.createInvestment(
        investmentType: investmentType,
        symbol: symbol,
        amount: amount,
        quantity: quantity,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, dynamic>> getPortfolio() async {
    try {
      final result = await remoteDataSource.getPortfolio();
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, dynamic>> getStocks() async {
    try {
      final result = await remoteDataSource.getStocks();
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<InvestmentGoal>>> getGoals() async {
    try {
      final result = await remoteDataSource.getGoals();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, dynamic>> createGoal({
    required String name,
    required double targetAmount,
    required double currentAmount,
    required String deadline,
    required List<String> fundingChannels,
  }) async {
    try {
      final result = await remoteDataSource.createGoal(
        name: name,
        targetAmount: targetAmount,
        currentAmount: currentAmount,
        deadline: deadline,
        fundingChannels: fundingChannels,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGoal(String goalId) async {
    try {
      await remoteDataSource.deleteGoal(goalId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<Sip>>> getSips() async {
    try {
      final result = await remoteDataSource.getSips();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Sip>> createSip({
    required String name,
    required String fundName,
    required String fundCategory,
    required double amount,
    required String frequency,
    required String startDate,
    required String accountId,
    double stepUpPct = 0,
    String? goalId,
  }) async {
    try {
      final result = await remoteDataSource.createSip(
        name: name,
        fundName: fundName,
        fundCategory: fundCategory,
        amount: amount,
        frequency: frequency,
        startDate: startDate,
        accountId: accountId,
        stepUpPct: stepUpPct,
        goalId: goalId,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Sip>> updateSip(
    String sipId, {
    double? amount,
    String? frequency,
    String? status,
    double? stepUpPct,
  }) async {
    try {
      final result = await remoteDataSource.updateSip(
        sipId,
        amount: amount,
        frequency: frequency,
        status: status,
        stepUpPct: stepUpPct,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, dynamic>> getFirstTimeTips() async {
    try {
      final result = await remoteDataSource.getFirstTimeTips();
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, dynamic>> markInvested() async {
    try {
      final result = await remoteDataSource.markInvested();
      return Right(result);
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
      message: e.response?.data['message'] ?? 'Server error: ${e.response?.statusCode}',
      code: '${e.response?.statusCode}',
      originalError: e,
    );
  }
}
