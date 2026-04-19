// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'savings_habit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavingsHabitModel _$SavingsHabitModelFromJson(Map<String, dynamic> json) =>
    _SavingsHabitModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      habitType: json['habitType'] as String,
      amountSaved: (json['amountSaved'] as num).toDouble(),
      targetAmount: (json['targetAmount'] as num).toDouble(),
      savingsRate: (json['savingsRate'] as num).toDouble(),
      startDate: DateTime.parse(json['startDate'] as String),
      targetDate: json['targetDate'] == null
          ? null
          : DateTime.parse(json['targetDate'] as String),
      frequencyDays: (json['frequencyDays'] as num).toInt(),
      frequency: json['frequency'] as String,
      completionRate: (json['completionRate'] as num).toDouble(),
      projectedAmount: (json['projectedAmount'] as num).toDouble(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$SavingsHabitModelToJson(_SavingsHabitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'habitType': instance.habitType,
      'amountSaved': instance.amountSaved,
      'targetAmount': instance.targetAmount,
      'savingsRate': instance.savingsRate,
      'startDate': instance.startDate.toIso8601String(),
      'targetDate': instance.targetDate?.toIso8601String(),
      'frequencyDays': instance.frequencyDays,
      'frequency': instance.frequency,
      'completionRate': instance.completionRate,
      'projectedAmount': instance.projectedAmount,
      'status': instance.status,
    };
