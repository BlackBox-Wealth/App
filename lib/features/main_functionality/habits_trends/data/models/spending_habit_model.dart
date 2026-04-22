import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/spending_habit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'spending_habit_model.freezed.dart';
part 'spending_habit_model.g.dart';

/// Data model for spending habits (with JSON serialization)
@freezed
abstract class SpendingHabitModel with _$SpendingHabitModel {
  const factory SpendingHabitModel({
    required String id,
    required String userId,
    required String category,
    required double totalAmount,
    required double averageAmount,
    required int transactionCount,
    required DateTime periodStart,
    required DateTime periodEnd,
    required Map<String, double> merchantBreakdown,
    required double changePercent,
    required String trend,
  }) = _SpendingHabitModel;

  factory SpendingHabitModel.fromJson(Map<String, dynamic> json) =>
      _$SpendingHabitModelFromJson(json);

  const SpendingHabitModel._();

  /// Convert to domain entity
  SpendingHabit toDomainEntity() {
    return SpendingHabit(
      id: id,
      userId: userId,
      category: category,
      totalAmount: totalAmount,
      averageAmount: averageAmount,
      transactionCount: transactionCount,
      periodStart: periodStart,
      periodEnd: periodEnd,
      merchantBreakdown: merchantBreakdown,
      changePercent: changePercent,
      trend: trend,
    );
  }
}
