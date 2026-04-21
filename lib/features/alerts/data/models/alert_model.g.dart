// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertModel _$AlertModelFromJson(Map<String, dynamic> json) => _AlertModel(
  id: json['id'] as String,
  userId: json['user_id'] as String?,
  alertType: json['alert_type'] as String,
  riskScore: (json['risk_score'] as num?)?.toDouble(),
  reason: json['reason'] as String?,
  description: json['description'] as String?,
  paymentId: json['payment_id'] as String?,
  amount: (json['amount'] as num).toDouble(),
  isRead: json['is_read'] as bool? ?? false,
  createdAt: DateTime.parse(json['created_at'] as String),
  readAt: json['read_at'] == null
      ? null
      : DateTime.parse(json['read_at'] as String),
  title: json['title'] as String?,
  severity: json['severity'] as String?,
  status: json['status'] as String?,
  category: json['category'] as String?,
  merchantName: json['merchant_name'] as String?,
  accountId: json['account_id'] as String?,
  transactionId: json['transaction_id'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$AlertModelToJson(_AlertModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'alert_type': instance.alertType,
      'risk_score': instance.riskScore,
      'reason': instance.reason,
      'description': instance.description,
      'payment_id': instance.paymentId,
      'amount': instance.amount,
      'is_read': instance.isRead,
      'created_at': instance.createdAt.toIso8601String(),
      'read_at': instance.readAt?.toIso8601String(),
      'title': instance.title,
      'severity': instance.severity,
      'status': instance.status,
      'category': instance.category,
      'merchant_name': instance.merchantName,
      'account_id': instance.accountId,
      'transaction_id': instance.transactionId,
      'metadata': instance.metadata,
    };
