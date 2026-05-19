// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoanModel _$LoanModelFromJson(Map<String, dynamic> json) => _LoanModel(
      id: json['id'] as String,
      loanType: json['loan_type'] as String,
      amount: (json['amount'] as num).toDouble(),
      tenureMonths: (json['tenure_months'] as num).toInt(),
      purpose: json['purpose'] as String,
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$LoanModelToJson(_LoanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'loan_type': instance.loanType,
      'amount': instance.amount,
      'tenure_months': instance.tenureMonths,
      'purpose': instance.purpose,
      'status': instance.status,
      'created_at': instance.createdAt,
    };
