import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/core/network/api_registry.dart';
import '../models/asset_model.dart';

abstract class AssetsRemoteDataSource {
  Future<List<AssetModel>> getAssets();
  Future<AssetModel> addAsset({
    required String name,
    required String assetType,
    required double purchasePrice,
    required double currentValuation,
    required String purchaseDate,
    String? description,
  });
  Future<void> deleteAsset(String assetId);
  Future<NetWorthSummaryModel> getNetWorthSummary();
}

class AssetsRemoteDataSourceImpl implements AssetsRemoteDataSource {
  final HttpClient _httpClient;

  AssetsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<List<AssetModel>> getAssets() => _httpClient.get(
        ApiEndpoints.assets,
        fromJson: (data) => (data as List)
            .map((e) => AssetModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  @override
  Future<AssetModel> addAsset({
    required String name,
    required String assetType,
    required double purchasePrice,
    required double currentValuation,
    required String purchaseDate,
    String? description,
  }) =>
      _httpClient.post(
        ApiEndpoints.assets,
        data: {
          'name': name,
          'asset_type': assetType,
          'purchase_price': purchasePrice,
          'current_valuation': currentValuation,
          'purchase_date': purchaseDate,
          'description': description,
        },
        fromJson: (data) => AssetModel.fromJson(data as Map<String, dynamic>),
      );

  @override
  Future<void> deleteAsset(String assetId) => _httpClient.delete(
        ApiEndpoints.assetById(assetId),
        fromJson: (_) {},
      );

  @override
  Future<NetWorthSummaryModel> getNetWorthSummary() => _httpClient.get(
        ApiEndpoints.assetsNetWorthSummary,
        fromJson: (data) =>
            NetWorthSummaryModel.fromJson(data as Map<String, dynamic>),
      );
}
