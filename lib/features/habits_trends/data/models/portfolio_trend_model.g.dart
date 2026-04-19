// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_trend_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortfolioTrendModel _$PortfolioTrendModelFromJson(Map<String, dynamic> json) =>
    _PortfolioTrendModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      date: DateTime.parse(json['date'] as String),
      portfolioValue: (json['portfolioValue'] as num).toDouble(),
      investedAmount: (json['investedAmount'] as num).toDouble(),
      gains: (json['gains'] as num).toDouble(),
      returnsPercent: (json['returnsPercent'] as num).toDouble(),
      assetAllocation: (json['assetAllocation'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      categoryReturns: (json['categoryReturns'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      xirr: (json['xirr'] as num).toDouble(),
      volatility: json['volatility'] as String,
    );

Map<String, dynamic> _$PortfolioTrendModelToJson(
        _PortfolioTrendModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'date': instance.date.toIso8601String(),
      'portfolioValue': instance.portfolioValue,
      'investedAmount': instance.investedAmount,
      'gains': instance.gains,
      'returnsPercent': instance.returnsPercent,
      'assetAllocation': instance.assetAllocation,
      'categoryReturns': instance.categoryReturns,
      'xirr': instance.xirr,
      'volatility': instance.volatility,
    };
