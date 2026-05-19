// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentInitiationModel _$PaymentInitiationModelFromJson(
  Map<String, dynamic> json,
) => _PaymentInitiationModel(
  paymentId: json['payment_id'] as String,
  fromAccountId: json['from_account_id'] as String,
  toAccountNumber: json['to_account_number'] as String?,
  toVpa: json['to_vpa'] as String?,
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String? ?? '',
  otpChannel: json['otp_channel'] as String? ?? 'email',
  status: json['status'] as String? ?? 'otp_pending',
);

Map<String, dynamic> _$PaymentInitiationModelToJson(
  _PaymentInitiationModel instance,
) => <String, dynamic>{
  'payment_id': instance.paymentId,
  'from_account_id': instance.fromAccountId,
  'to_account_number': instance.toAccountNumber,
  'to_vpa': instance.toVpa,
  'amount': instance.amount,
  'description': instance.description,
  'otp_channel': instance.otpChannel,
  'status': instance.status,
};

_PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) => _PaymentModel(
  id: json['id'] as String,
  fromAccountId: json['from_account_id'] as String,
  toAccountNumber: json['to_account_number'] as String?,
  toVpa: json['to_vpa'] as String?,
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String? ?? '',
  status: json['status'] as String? ?? 'pending',
  failureReason: json['failure_reason'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
);

Map<String, dynamic> _$PaymentModelToJson(_PaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from_account_id': instance.fromAccountId,
      'to_account_number': instance.toAccountNumber,
      'to_vpa': instance.toVpa,
      'amount': instance.amount,
      'description': instance.description,
      'status': instance.status,
      'failure_reason': instance.failureReason,
      'created_at': instance.createdAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
    };

_PaymentQrModel _$PaymentQrModelFromJson(Map<String, dynamic> json) =>
    _PaymentQrModel(
      qrData: json['qr_data'] as String,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$PaymentQrModelToJson(_PaymentQrModel instance) =>
    <String, dynamic>{
      'qr_data': instance.qrData,
      'amount': instance.amount,
      'description': instance.description,
    };
