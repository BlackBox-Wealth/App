import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/savings_habit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'savings_habit_model.freezed.dart';
part 'savings_habit_model.g.dart';

/// Data model for savings habits (with JSON serialization)
@freezed
abstract class SavingsHabitModel with _$SavingsHabitModel {
  const SavingsHabitModel._();

  const factory SavingsHabitModel({
    required String id,
    required String userId,
    required String habitType,
    required double amountSaved,
    required double targetAmount,
    required double savingsRate,
    required DateTime startDate,
    required DateTime? targetDate,
    required int frequencyDays,
    required String frequency,
    required double completionRate,
    required double projectedAmount,
    required String status,
  }) = _SavingsHabitModel;

  factory SavingsHabitModel.fromJson(Map<String, dynamic> json) =>
      _$SavingsHabitModelFromJson(json);
}

extension SavingsHabitModelX on SavingsHabitModel {
  SavingsHabit toDomainEntity() {
    return SavingsHabit(
      id: id,
      userId: userId,
      habitType: habitType,
      amountSaved: amountSaved,
      targetAmount: targetAmount,
      savingsRate: savingsRate,
      startDate: startDate,
      targetDate: targetDate,
      frequencyDays: frequencyDays,
      frequency: frequency,
      completionRate: completionRate,
      projectedAmount: projectedAmount,
      status: status,
    );
  }
}
