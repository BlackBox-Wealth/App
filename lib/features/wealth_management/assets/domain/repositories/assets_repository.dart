import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/asset.dart';

abstract class AssetsRepository {
  Future<Either<Failure, List<Asset>>> getAssets();
  Future<Either<Failure, Asset>> addAsset({
    required String name,
    required String assetType,
    required double purchasePrice,
    required double currentValuation,
    required String purchaseDate,
    String? description,
  });
  Future<Either<Failure, void>> deleteAsset(String assetId);
  Future<Either<Failure, NetWorthSummary>> getNetWorthSummary();
}
