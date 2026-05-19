// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) =>
    _TransactionModel(
      id: json['id'] as String,
      accountId: json['account_id'] as String,
      userId: json['user_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      transactionType: json['transaction_type'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      riskScore: (json['risk_score'] as num).toDouble(),
      budgetAlert: json['budget_alert'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      toAccountId: json['to_account_id'] as String?,
    );

Map<String, dynamic> _$TransactionModelToJson(_TransactionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_id': instance.accountId,
      'user_id': instance.userId,
      'amount': instance.amount,
      'transaction_type': instance.transactionType,
      'category': instance.category,
      'description': instance.description,
      'status': instance.status,
      'risk_score': instance.riskScore,
      'budget_alert': instance.budgetAlert,
      'created_at': instance.createdAt.toIso8601String(),
      'to_account_id': instance.toAccountId,
    };

_SpendingAnalysisModel _$SpendingAnalysisModelFromJson(
  Map<String, dynamic> json,
) => _SpendingAnalysisModel(
  periodMonths: (json['period_months'] as num).toInt(),
  totalSpent: (json['total_spent'] as num).toDouble(),
  categories: (json['categories'] as List<dynamic>)
      .map((e) => CategorySpendingModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SpendingAnalysisModelToJson(
  _SpendingAnalysisModel instance,
) => <String, dynamic>{
  'period_months': instance.periodMonths,
  'total_spent': instance.totalSpent,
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
