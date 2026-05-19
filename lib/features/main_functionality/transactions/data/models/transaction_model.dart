import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String accountId,
    required String userId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    required String status,
    required double riskScore,
    String? budgetAlert,
    required DateTime createdAt,
    String? toAccountId,
  }) = _TransactionModel;

  const TransactionModel._();

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}

@freezed
abstract class SpendingAnalysisModel with _$SpendingAnalysisModel {
  const factory SpendingAnalysisModel({
    required int periodMonths,
    required double totalSpent,
    required List<CategorySpendingModel> categories,
  }) = _SpendingAnalysisModel;

  const SpendingAnalysisModel._();

  factory SpendingAnalysisModel.fromJson(Map<String, dynamic> json) =>
      _$SpendingAnalysisModelFromJson(json);
}

@freezed
abstract class CategorySpendingModel with _$CategorySpendingModel {
  const factory CategorySpendingModel({
    required String category,
    required double total,
    required int count,
    required double average,
    required double percentage,
  }) = _CategorySpendingModel;

  const CategorySpendingModel._();

  factory CategorySpendingModel.fromJson(Map<String, dynamic> json) =>
      _$CategorySpendingModelFromJson(json);
}

extension TransactionModelMapper on TransactionModel {
  Transaction toDomainEntity() => Transaction(
        id: id,
        accountId: accountId,
        userId: userId,
        amount: amount,
        transactionType: transactionType,
        category: category,
        description: description,
        status: status,
        riskScore: riskScore,
        budgetAlert: budgetAlert,
        createdAt: createdAt,
        toAccountId: toAccountId,
      );
}

extension SpendingAnalysisModelMapper on SpendingAnalysisModel {
  SpendingAnalysis toDomainEntity() => SpendingAnalysis(
        periodMonths: periodMonths,
        totalSpent: totalSpent,
        categories: categories.map((c) => c.toDomainEntity()).toList(),
      );
}

extension CategorySpendingModelMapper on CategorySpendingModel {
  CategorySpending toDomainEntity() => CategorySpending(
        category: category,
        total: total,
        count: count,
        average: average,
        percentage: percentage,
      );
}
