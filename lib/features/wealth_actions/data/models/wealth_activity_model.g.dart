// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wealth_activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WealthActivityModel _$WealthActivityModelFromJson(Map<String, dynamic> json) =>
    _WealthActivityModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      steps: (json['steps'] as List<dynamic>)
          .map((e) => ActivityStepModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String,
      currentStepIndex: (json['currentStepIndex'] as num).toInt(),
      data: json['data'] as Map<String, dynamic>,
      createdAt: DateTime.parse(json['createdAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      relatedActionId: json['relatedActionId'] as String?,
      required: json['required'] as bool,
      estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$WealthActivityModelToJson(
        _WealthActivityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'steps': instance.steps,
      'status': instance.status,
      'currentStepIndex': instance.currentStepIndex,
      'data': instance.data,
      'createdAt': instance.createdAt.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'relatedActionId': instance.relatedActionId,
      'required': instance.required,
      'estimatedMinutes': instance.estimatedMinutes,
    };

_ActivityStepModel _$ActivityStepModelFromJson(Map<String, dynamic> json) =>
    _ActivityStepModel(
      index: (json['index'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      fields: json['fields'] as Map<String, dynamic>,
      required: json['required'] as bool,
      helpText: json['helpText'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$ActivityStepModelToJson(_ActivityStepModel instance) =>
    <String, dynamic>{
      'index': instance.index,
      'title': instance.title,
      'description': instance.description,
      'type': instance.type,
      'fields': instance.fields,
      'required': instance.required,
      'helpText': instance.helpText,
      'icon': instance.icon,
    };

_ActivityProgressModel _$ActivityProgressModelFromJson(
        Map<String, dynamic> json) =>
    _ActivityProgressModel(
      activityId: json['activityId'] as String,
      userId: json['userId'] as String,
      currentStep: (json['currentStep'] as num).toInt(),
      completedSteps: json['completedSteps'] as Map<String, dynamic>,
      startedAt: DateTime.parse(json['startedAt'] as String),
      lastUpdatedAt: json['lastUpdatedAt'] == null
          ? null
          : DateTime.parse(json['lastUpdatedAt'] as String),
      abandoned: json['abandoned'] as bool,
    );

Map<String, dynamic> _$ActivityProgressModelToJson(
        _ActivityProgressModel instance) =>
    <String, dynamic>{
      'activityId': instance.activityId,
      'userId': instance.userId,
      'currentStep': instance.currentStep,
      'completedSteps': instance.completedSteps,
      'startedAt': instance.startedAt.toIso8601String(),
      'lastUpdatedAt': instance.lastUpdatedAt?.toIso8601String(),
      'abandoned': instance.abandoned,
    };
