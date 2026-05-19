// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sip_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SipModel _$SipModelFromJson(Map<String, dynamic> json) => _SipModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      accountId: json['account_id'] as String,
      name: json['name'] as String,
      fundName: json['fund_name'] as String,
      fundCategory: json['fund_category'] as String,
      amount: (json['amount'] as num).toDouble(),
      frequency: json['frequency'] as String,
      status: json['status'] as String,
      startDate: json['start_date'] as String,
      nextInstallment: json['next_installment'] as String?,
      totalInvested: (json['total_invested'] as num).toDouble(),
      currentValue: (json['current_value'] as num).toDouble(),
      profitLoss: (json['profit_loss'] as num).toDouble(),
      profitLossPct: (json['profit_loss_pct'] as num).toDouble(),
      installmentsCount: (json['installments_count'] as num).toInt(),
      stepUpPct: (json['step_up_pct'] as num).toDouble(),
      goalId: json['goal_id'] as String?,
      riskLevel: json['risk_level'] as String,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$SipModelToJson(_SipModel instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'account_id': instance.accountId,
      'name': instance.name,
      'fund_name': instance.fundName,
      'fund_category': instance.fundCategory,
      'amount': instance.amount,
      'frequency': instance.frequency,
      'status': instance.status,
      'start_date': instance.startDate,
      'next_installment': instance.nextInstallment,
      'total_invested': instance.totalInvested,
      'current_value': instance.currentValue,
      'profit_loss': instance.profitLoss,
      'profit_loss_pct': instance.profitLossPct,
      'installments_count': instance.installmentsCount,
      'step_up_pct': instance.stepUpPct,
      'goal_id': instance.goalId,
      'risk_level': instance.riskLevel,
      'created_at': instance.createdAt,
    };
