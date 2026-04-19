// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trend_data_point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrendDataPointModel _$TrendDataPointModelFromJson(Map<String, dynamic> json) =>
    _TrendDataPointModel(
      date: DateTime.parse(json['date'] as String),
      value: (json['value'] as num).toDouble(),
      previousValue: (json['previousValue'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TrendDataPointModelToJson(
        _TrendDataPointModel instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'value': instance.value,
      'previousValue': instance.previousValue,
    };
