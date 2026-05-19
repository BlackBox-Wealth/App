// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssetModel _$AssetModelFromJson(Map<String, dynamic> json) => _AssetModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      assetType: json['asset_type'] as String,
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      currentValuation: (json['current_valuation'] as num).toDouble(),
      appreciation: (json['appreciation'] as num).toDouble(),
      appreciationPct: (json['appreciation_pct'] as num).toDouble(),
      purchaseDate: json['purchase_date'] as String,
      description: json['description'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$AssetModelToJson(_AssetModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'asset_type': instance.assetType,
      'purchase_price': instance.purchasePrice,
      'current_valuation': instance.currentValuation,
      'appreciation': instance.appreciation,
      'appreciation_pct': instance.appreciationPct,
      'purchase_date': instance.purchaseDate,
      'description': instance.description,
      'created_at': instance.createdAt,
    };

_NetWorthSummaryModel _$NetWorthSummaryModelFromJson(
        Map<String, dynamic> json) =>
    _NetWorthSummaryModel(
      liquidCash: (json['liquid_cash'] as num).toDouble(),
      investments: (json['investments'] as num).toDouble(),
      physicalAssets: (json['physical_assets'] as num).toDouble(),
      totalNetWorth: (json['total_net_worth'] as num).toDouble(),
      assetDistribution:
          json['asset_distribution'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$NetWorthSummaryModelToJson(
        _NetWorthSummaryModel instance) =>
    <String, dynamic>{
      'liquid_cash': instance.liquidCash,
      'investments': instance.investments,
      'physical_assets': instance.physicalAssets,
      'total_net_worth': instance.totalNetWorth,
      'asset_distribution': instance.assetDistribution,
    };
