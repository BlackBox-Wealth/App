// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wealth_action_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WealthActionModel _$WealthActionModelFromJson(Map<String, dynamic> json) =>
    _WealthActionModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      actionType: json['actionType'] as String,
      priority: (json['priority'] as num).toDouble(),
      status: json['status'] as String,
      estimatedMonthlyImpact: (json['estimatedMonthlyImpact'] as num)
          .toDouble(),
      estimatedAnnualImpact: (json['estimatedAnnualImpact'] as num).toDouble(),
      timeline: json['timeline'] as String,
      targetMetric: json['targetMetric'] as String,
      currentValue: (json['currentValue'] as num?)?.toDouble(),
      targetValue: (json['targetValue'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      estimatedEffortMinutes: (json['estimatedEffortMinutes'] as num?)?.toInt(),
      requiresExternalSetup: json['requiresExternalSetup'] as bool,
      relatedGoalId: json['relatedGoalId'] as String?,
    );

Map<String, dynamic> _$WealthActionModelToJson(_WealthActionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'category': instance.category,
      'title': instance.title,
      'description': instance.description,
      'actionType': instance.actionType,
      'priority': instance.priority,
      'status': instance.status,
      'estimatedMonthlyImpact': instance.estimatedMonthlyImpact,
      'estimatedAnnualImpact': instance.estimatedAnnualImpact,
      'timeline': instance.timeline,
      'targetMetric': instance.targetMetric,
      'currentValue': instance.currentValue,
      'targetValue': instance.targetValue,
      'createdAt': instance.createdAt.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'estimatedEffortMinutes': instance.estimatedEffortMinutes,
      'requiresExternalSetup': instance.requiresExternalSetup,
      'relatedGoalId': instance.relatedGoalId,
    };
