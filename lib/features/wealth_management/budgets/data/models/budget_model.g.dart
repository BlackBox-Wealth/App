// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BudgetModel _$BudgetModelFromJson(Map<String, dynamic> json) => _BudgetModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      category: json['category'] as String,
      amountLimit: (json['amount_limit'] as num).toDouble(),
      currentSpent: (json['current_spent'] as num).toDouble(),
      remaining: (json['remaining'] as num).toDouble(),
      period: json['period'] as String,
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$BudgetModelToJson(_BudgetModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'category': instance.category,
      'amount_limit': instance.amountLimit,
      'current_spent': instance.currentSpent,
      'remaining': instance.remaining,
      'period': instance.period,
      'status': instance.status,
      'created_at': instance.createdAt,
    };
