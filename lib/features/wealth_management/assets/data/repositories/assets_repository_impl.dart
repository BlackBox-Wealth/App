import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../../domain/entities/asset.dart';
import '../../domain/repositories/assets_repository.dart';
import '../datasources/assets_remote_datasource.dart';

class AssetsRepositoryImpl implements AssetsRepository {
  final AssetsRemoteDataSource remoteDataSource;

  AssetsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Asset>>> getAssets() async {
    try {
      final result = await remoteDataSource.getAssets();
      return Right(result.map((m) => m.toDomainEntity()).toList());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, Asset>> addAsset({
    required String name,
    required String assetType,
    required double purchasePrice,
    required double currentValuation,
    required String purchaseDate,
    String? description,
  }) async {
    try {
      final result = await remoteDataSource.addAsset(
        name: name,
        assetType: assetType,
        purchasePrice: purchasePrice,
        currentValuation: currentValuation,
        purchaseDate: purchaseDate,
        description: description,
      );
      return Right(result.toDomainEntity());
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAsset(String assetId) async {
    try {
      await remoteDataSource.deleteAsset(assetId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_mapError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), originalError: e));
    }
  }

  @override
  Future<Either<Failure, NetWorthSummary>> getNetWorthSummary() async {
    try {
      final result = await remoteDataSource.getNetWorthSummary();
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
