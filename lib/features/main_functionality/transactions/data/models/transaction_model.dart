import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String account_id,
    required String user_id,
    required double amount,
    required String transaction_type,
    required String category,
    required String description,
    required String status,
    required double risk_score,
    required DateTime created_at,
    String? to_account_id,
  }) = _TransactionModel;

  const TransactionModel._();

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}

@freezed
abstract class SpendingAnalysisModel with _$SpendingAnalysisModel {
  const factory SpendingAnalysisModel({
    required int period_months,
    required double total_spent,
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

// Mappers
extension TransactionModelMapper on TransactionModel {
  Transaction toDomainEntity() {
    return Transaction(
      id: id,
      accountId: account_id,
      userId: user_id,
      amount: amount.toDouble(),
      transactionType: transaction_type,
      category: category,
      description: description,
      status: status,
      riskScore: risk_score,
      createdAt: created_at,
      toAccountId: to_account_id,
    );
  }
}

extension TransactionDomainMapper on Transaction {
  TransactionModel toModel() {
    return TransactionModel(
      id: id,
      account_id: accountId,
      user_id: userId,
      amount: amount,
      transaction_type: transactionType,
      category: category,
      description: description,
      status: status,
      risk_score: riskScore,
      created_at: createdAt,
      to_account_id: toAccountId,
    );
  }
}

extension SpendingAnalysisModelMapper on SpendingAnalysisModel {
  SpendingAnalysis toDomainEntity() {
    return SpendingAnalysis(
      periodMonths: period_months,
      totalSpent: total_spent,
      categories: categories.map((cat) => cat.toDomainEntity()).toList(),
    );
  }
}

extension CategorySpendingModelMapper on CategorySpendingModel {
  CategorySpending toDomainEntity() {
    return CategorySpending(
      category: category,
      total: total,
      count: count,
      average: average,
      percentage: percentage,
    );
  }
}
