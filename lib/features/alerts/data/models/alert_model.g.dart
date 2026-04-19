// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertModel _$AlertModelFromJson(Map<String, dynamic> json) => _AlertModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      type: json['type'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String?,
      merchantName: json['merchantName'] as String?,
      accountId: json['accountId'] as String?,
      transactionId: json['transactionId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      viewedAt: json['viewedAt'] == null
          ? null
          : DateTime.parse(json['viewedAt'] as String),
      dismissedAt: json['dismissedAt'] == null
          ? null
          : DateTime.parse(json['dismissedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$AlertModelToJson(_AlertModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'type': instance.type,
      'severity': instance.severity,
      'status': instance.status,
      'title': instance.title,
      'description': instance.description,
      'amount': instance.amount,
      'category': instance.category,
      'merchantName': instance.merchantName,
      'accountId': instance.accountId,
      'transactionId': instance.transactionId,
      'createdAt': instance.createdAt.toIso8601String(),
      'viewedAt': instance.viewedAt?.toIso8601String(),
      'dismissedAt': instance.dismissedAt?.toIso8601String(),
      'metadata': instance.metadata,
    };
