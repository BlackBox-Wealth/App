// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_insight_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FinancialInsightModel _$FinancialInsightModelFromJson(
        Map<String, dynamic> json) =>
    _FinancialInsightModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      actionType: json['actionType'] as String,
      metric: (json['metric'] as num?)?.toDouble(),
      comparison: json['comparison'] as String?,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      isRead: json['isRead'] as bool,
      actionUrl: json['actionUrl'] as String?,
    );

Map<String, dynamic> _$FinancialInsightModelToJson(
        _FinancialInsightModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'category': instance.category,
      'title': instance.title,
      'message': instance.message,
      'actionType': instance.actionType,
      'metric': instance.metric,
      'comparison': instance.comparison,
      'generatedAt': instance.generatedAt.toIso8601String(),
      'isRead': instance.isRead,
      'actionUrl': instance.actionUrl,
    };
