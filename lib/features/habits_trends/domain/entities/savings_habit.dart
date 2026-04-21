import 'package:freezed_annotation/freezed_annotation.dart';

part 'savings_habit.freezed.dart';

/// Savings habit tracking
@freezed
abstract class SavingsHabit with _$SavingsHabit {
  const factory SavingsHabit({
    required String id,
    required String userId,
    required String
        habitType, // recurring_deposit, monthly_savings, emergency_fund, goal_based
    required double amountSaved,
    required double targetAmount,
    required double savingsRate, // percentage of income
    required DateTime startDate,
    required DateTime? targetDate,
    required int frequencyDays, // e.g., 30 for monthly
    required String frequency, // daily, weekly, monthly, quarterly, annual
    required double completionRate, // 0-100, % of on-time deposits
    required double projectedAmount, // projected by target date
    required String status, // active, paused, completed, failed
  }) = _SavingsHabit;

  const SavingsHabit._();

  /// Calculate months until target
  int? get monthsToTarget {
    if (targetDate == null) return null;
    final diff = targetDate!.difference(DateTime.now());
    return (diff.inDays / 30).ceil();
  }

  /// Calculate progress percentage
  double get progressPercent =>
      (amountSaved / targetAmount * 100).clamp(0, 100);
}
