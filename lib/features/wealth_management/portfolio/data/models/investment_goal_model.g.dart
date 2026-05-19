// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment_goal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvestmentGoalModel _$InvestmentGoalModelFromJson(
        Map<String, dynamic> json) =>
    _InvestmentGoalModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      targetAmount: (json['target_amount'] as num).toDouble(),
      currentAmount: (json['current_amount'] as num).toDouble(),
      deadline: json['deadline'] as String,
      fundingChannels: (json['funding_channels'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$InvestmentGoalModelToJson(
        _InvestmentGoalModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'target_amount': instance.targetAmount,
      'current_amount': instance.currentAmount,
      'deadline': instance.deadline,
      'funding_channels': instance.fundingChannels,
    };
