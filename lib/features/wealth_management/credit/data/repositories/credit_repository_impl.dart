import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart';
import '../datasources/credit_remote_datasource.dart';

class CreditRepositoryImpl implements CreditRepository {
  final CreditRemoteDataSource remoteDataSource;

  CreditRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, dynamic>> getCreditScore() async {
    try {
      final result = await remoteDataSource.getCreditScore();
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
      message: e.response?.data['message'] ??
          'Server error: ${e.response?.statusCode}',
      code: '${e.response?.statusCode}',
      originalError: e,
    );
  }
}
