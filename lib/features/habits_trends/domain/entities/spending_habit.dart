import 'package:freezed_annotation/freezed_annotation.dart';

part 'spending_habit.freezed.dart';

/// Spending habit aggregated data
@freezed
abstract class SpendingHabit with _$SpendingHabit {
  const factory SpendingHabit({
    required String id,
    required String userId,
    required String category,
    required double totalAmount,
    required double averageAmount,
    required int transactionCount,
    required DateTime periodStart,
    required DateTime periodEnd,
    required Map<String, double> merchantBreakdown,
    required double changePercent, // compared to previous period
    required String trend, // increasing, decreasing, stable
  }) = _SpendingHabit;
}
