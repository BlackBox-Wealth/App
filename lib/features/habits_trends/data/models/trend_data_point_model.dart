import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/trend_data_point.dart';

part 'trend_data_point_model.freezed.dart';
part 'trend_data_point_model.g.dart';

/// Data model for trend data points (with JSON serialization)
@freezed
abstract class TrendDataPointModel with _$TrendDataPointModel {
  const TrendDataPointModel._();

  const factory TrendDataPointModel({
    required DateTime date,
    required double value,
    required double? previousValue,
  }) = _TrendDataPointModel;

  factory TrendDataPointModel.fromJson(Map<String, dynamic> json) =>
      _$TrendDataPointModelFromJson(json);
}

extension TrendDataPointModelX on TrendDataPointModel {
  TrendDataPoint toDomainEntity() {
    return TrendDataPoint(
      date: date,
      value: value,
      previousValue: previousValue,
    );
  }
}
