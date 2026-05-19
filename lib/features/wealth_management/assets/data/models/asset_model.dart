import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/asset.dart';

// ignore_for_file: invalid_annotation_target
part 'asset_model.freezed.dart';
part 'asset_model.g.dart';

@freezed
abstract class AssetModel with _$AssetModel {
  const AssetModel._();

  const factory AssetModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    @JsonKey(name: 'asset_type') required String assetType,
    @JsonKey(name: 'purchase_price') required double purchasePrice,
    @JsonKey(name: 'current_valuation') required double currentValuation,
    required double appreciation,
    @JsonKey(name: 'appreciation_pct') required double appreciationPct,
    @JsonKey(name: 'purchase_date') required String purchaseDate,
    String? description,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _AssetModel;

  factory AssetModel.fromJson(Map<String, dynamic> json) =>
      _$AssetModelFromJson(json);

  Asset toDomainEntity() => Asset(
        id: id,
        userId: userId,
        name: name,
        assetType: assetType,
        purchasePrice: purchasePrice,
        currentValuation: currentValuation,
        appreciation: appreciation,
        appreciationPct: appreciationPct,
        purchaseDate: purchaseDate,
        description: description,
        createdAt: createdAt,
      );
}

@freezed
abstract class NetWorthSummaryModel with _$NetWorthSummaryModel {
  const NetWorthSummaryModel._();

  const factory NetWorthSummaryModel({
    @JsonKey(name: 'liquid_cash') required double liquidCash,
    required double investments,
    @JsonKey(name: 'physical_assets') required double physicalAssets,
    @JsonKey(name: 'total_net_worth') required double totalNetWorth,
    @JsonKey(name: 'asset_distribution')
    required Map<String, dynamic> assetDistribution,
  }) = _NetWorthSummaryModel;

  factory NetWorthSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$NetWorthSummaryModelFromJson(json);

  NetWorthSummary toDomainEntity() => NetWorthSummary(
        liquidCash: liquidCash,
        investments: investments,
        physicalAssets: physicalAssets,
        totalNetWorth: totalNetWorth,
        assetDistribution: assetDistribution,
      );
}
