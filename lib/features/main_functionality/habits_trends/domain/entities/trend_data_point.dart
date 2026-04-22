import 'package:freezed_annotation/freezed_annotation.dart';

part 'trend_data_point.freezed.dart';

/// Represents a single data point in a trend
@freezed
abstract class TrendDataPoint with _$TrendDataPoint {
  const factory TrendDataPoint({
    required DateTime date,
    required double value,
    required double? previousValue,
  }) = _TrendDataPoint;

  const TrendDataPoint._();

  /// Calculate the percentage change from previous value
  double? get changePercent {
    if (previousValue == null || previousValue == 0) return null;
    return ((value - previousValue!) / previousValue!) * 100;
  }

  /// Whether the value increased
  bool get isIncrease => (previousValue ?? 0) < value;
}
