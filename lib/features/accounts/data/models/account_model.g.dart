// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountModel _$AccountModelFromJson(Map<String, dynamic> json) =>
    _AccountModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      accountNumber: json['account_number'] as String,
      accountType: json['account_type'] as String,
      bankName: json['bank_name'] as String,
      balance: (json['balance'] as num).toDouble(),
      currency: json['currency'] as String,
      status: json['status'] as String,
      isExternal: json['is_external'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AccountModelToJson(_AccountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'account_number': instance.accountNumber,
      'account_type': instance.accountType,
      'bank_name': instance.bankName,
      'balance': instance.balance,
      'currency': instance.currency,
      'status': instance.status,
      'is_external': instance.isExternal,
      'created_at': instance.createdAt.toIso8601String(),
    };
