import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/shared/models/domain_models.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart';
import '../datasources/tax_remote_datasource.dart';

class TaxRepositoryImpl implements TaxRepository {
  final TaxRemoteDataSource remoteDataSource;

  TaxRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, TaxSummary>> getTaxSummary() async {
    try {
      final result = await remoteDataSource.getTaxSummary();
      return Right(TaxSummary.fromJson(result));
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, List<TaxSavingOpportunity>>>
      getTaxSavingOpportunities() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, String>> downloadTaxReport() async {
    return const Right('');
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
      message: e.response?.data['message'] ??
          'Server error: ${e.response?.statusCode}',
      code: '${e.response?.statusCode}',
      originalError: e,
    );
  }
}
