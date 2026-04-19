// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_threshold_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertThresholdModel _$AlertThresholdModelFromJson(Map<String, dynamic> json) =>
    _AlertThresholdModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      threshold: (json['threshold'] as num).toDouble(),
      currency: json['currency'] as String,
      category: json['category'] as String?,
      accountId: json['accountId'] as String?,
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$AlertThresholdModelToJson(
        _AlertThresholdModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'type': instance.type,
      'threshold': instance.threshold,
      'currency': instance.currency,
      'category': instance.category,
      'accountId': instance.accountId,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'metadata': instance.metadata,
    };
