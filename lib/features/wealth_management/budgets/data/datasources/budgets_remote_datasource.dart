import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/core/network/api_registry.dart';
import '../models/budget_model.dart';

abstract class BudgetsRemoteDataSource {
  Future<List<BudgetModel>> getBudgets();
  Future<BudgetModel> setBudget({
    required String category,
    required double amountLimit,
    required String period,
  });
  Future<void> deleteBudget(String budgetId);
}

class BudgetsRemoteDataSourceImpl implements BudgetsRemoteDataSource {
  final HttpClient _httpClient;

  BudgetsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<List<BudgetModel>> getBudgets() => _httpClient.get(
        ApiEndpoints.budgets,
        fromJson: (data) => (data as List)
            .map((e) => BudgetModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  @override
  Future<BudgetModel> setBudget({
    required String category,
    required double amountLimit,
    required String period,
  }) =>
      _httpClient.post(
        ApiEndpoints.budgets,
        data: {
          'category': category,
          'amount_limit': amountLimit,
          'period': period,
        },
        fromJson: (data) => BudgetModel.fromJson(data as Map<String, dynamic>),
      );

  @override
  Future<void> deleteBudget(String budgetId) => _httpClient.delete(
        ApiEndpoints.budgetById(budgetId),
        fromJson: (_) {},
      );
}
