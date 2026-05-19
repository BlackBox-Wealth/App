import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/budget.dart';

// ignore_for_file: invalid_annotation_target
part 'budget_model.freezed.dart';
part 'budget_model.g.dart';

@freezed
abstract class BudgetModel with _$BudgetModel {
  const BudgetModel._();

  const factory BudgetModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String category,
    @JsonKey(name: 'amount_limit') required double amountLimit,
    @JsonKey(name: 'current_spent') required double currentSpent,
    required double remaining,
    required String period,
    required String status,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _BudgetModel;

  factory BudgetModel.fromJson(Map<String, dynamic> json) =>
      _$BudgetModelFromJson(json);

  Budget toDomainEntity() => Budget(
        id: id,
        userId: userId,
        category: category,
        amountLimit: amountLimit,
        currentSpent: currentSpent,
        remaining: remaining,
        period: period,
        status: status,
        createdAt: createdAt,
      );
}
