// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentInitiationModel _$PaymentInitiationModelFromJson(
  Map<String, dynamic> json,
) => _PaymentInitiationModel(
  requestId: json['request_id'] as String,
  accountId: json['account_id'] as String,
  recipientBank: json['recipient_bank'] as String,
  recipientAccount: json['recipient_account'] as String,
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$PaymentInitiationModelToJson(
  _PaymentInitiationModel instance,
) => <String, dynamic>{
  'request_id': instance.requestId,
  'account_id': instance.accountId,
  'recipient_bank': instance.recipientBank,
  'recipient_account': instance.recipientAccount,
  'amount': instance.amount,
  'description': instance.description,
  'status': instance.status,
  'created_at': instance.createdAt.toIso8601String(),
};

_PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) =>
    _PaymentModel(
      id: json['id'] as String,
      accountId: json['account_id'] as String,
      requestId: json['request_id'] as String,
      recipientBank: json['recipient_bank'] as String,
      recipientAccount: json['recipient_account'] as String,
      recipientName: json['recipient_name'] as String,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String,
      status: json['status'] as String,
      failureReason: json['failure_reason'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
    );

Map<String, dynamic> _$PaymentModelToJson(_PaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_id': instance.accountId,
      'request_id': instance.requestId,
      'recipient_bank': instance.recipientBank,
      'recipient_account': instance.recipientAccount,
      'recipient_name': instance.recipientName,
      'amount': instance.amount,
      'description': instance.description,
      'status': instance.status,
      'failure_reason': instance.failureReason,
      'created_at': instance.createdAt.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
    };
