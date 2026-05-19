// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvestmentModel _$InvestmentModelFromJson(Map<String, dynamic> json) =>
    _InvestmentModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      investmentType: json['investment_type'] as String,
      symbol: json['symbol'] as String,
      amount: (json['amount'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      buyPrice: (json['buy_price'] as num).toDouble(),
      currentPrice: (json['current_price'] as num).toDouble(),
      currentValue: (json['current_value'] as num).toDouble(),
      profitLoss: (json['profit_loss'] as num).toDouble(),
      profitLossPct: (json['profit_loss_pct'] as num).toDouble(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$InvestmentModelToJson(_InvestmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'investment_type': instance.investmentType,
      'symbol': instance.symbol,
      'amount': instance.amount,
      'quantity': instance.quantity,
      'buy_price': instance.buyPrice,
      'current_price': instance.currentPrice,
      'current_value': instance.currentValue,
      'profit_loss': instance.profitLoss,
      'profit_loss_pct': instance.profitLossPct,
      'created_at': instance.createdAt,
    };
