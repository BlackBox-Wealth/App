// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spending_habit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SpendingHabitModel _$SpendingHabitModelFromJson(Map<String, dynamic> json) =>
    _SpendingHabitModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      category: json['category'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      averageAmount: (json['averageAmount'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      merchantBreakdown:
          (json['merchantBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      changePercent: (json['changePercent'] as num).toDouble(),
      trend: json['trend'] as String,
    );

Map<String, dynamic> _$SpendingHabitModelToJson(_SpendingHabitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'category': instance.category,
      'totalAmount': instance.totalAmount,
      'averageAmount': instance.averageAmount,
      'transactionCount': instance.transactionCount,
      'periodStart': instance.periodStart.toIso8601String(),
      'periodEnd': instance.periodEnd.toIso8601String(),
      'merchantBreakdown': instance.merchantBreakdown,
      'changePercent': instance.changePercent,
      'trend': instance.trend,
    };
