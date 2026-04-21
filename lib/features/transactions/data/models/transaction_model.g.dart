// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) =>
    _TransactionModel(
      id: json['id'] as String,
      account_id: json['account_id'] as String,
      user_id: json['user_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      transaction_type: json['transaction_type'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      risk_score: (json['risk_score'] as num).toDouble(),
      created_at: DateTime.parse(json['created_at'] as String),
      to_account_id: json['to_account_id'] as String?,
    );

Map<String, dynamic> _$TransactionModelToJson(_TransactionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_id': instance.account_id,
      'user_id': instance.user_id,
      'amount': instance.amount,
      'transaction_type': instance.transaction_type,
      'category': instance.category,
      'description': instance.description,
      'status': instance.status,
      'risk_score': instance.risk_score,
      'created_at': instance.created_at.toIso8601String(),
      'to_account_id': instance.to_account_id,
    };

_SpendingAnalysisModel _$SpendingAnalysisModelFromJson(
  Map<String, dynamic> json,
) => _SpendingAnalysisModel(
  period_months: (json['period_months'] as num).toInt(),
  total_spent: (json['total_spent'] as num).toDouble(),
  categories: (json['categories'] as List<dynamic>)
      .map((e) => CategorySpendingModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SpendingAnalysisModelToJson(
  _SpendingAnalysisModel instance,
) => <String, dynamic>{
  'period_months': instance.period_months,
  'total_spent': instance.total_spent,
  'categories': instance.categories,
};

_CategorySpendingModel _$CategorySpendingModelFromJson(
  Map<String, dynamic> json,
) => _CategorySpendingModel(
  category: json['category'] as String,
  total: (json['total'] as num).toDouble(),
  count: (json['count'] as num).toInt(),
  average: (json['average'] as num).toDouble(),
  percentage: (json['percentage'] as num).toDouble(),
);

Map<String, dynamic> _$CategorySpendingModelToJson(
  _CategorySpendingModel instance,
) => <String, dynamic>{
  'category': instance.category,
  'total': instance.total,
  'count': instance.count,
  'average': instance.average,
  'percentage': instance.percentage,
};
