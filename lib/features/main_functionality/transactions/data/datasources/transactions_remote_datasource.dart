import '../../../../../core/network/http_client.dart';
import '../models/transaction_model.dart';

/// Abstract interface for transactions remote data source
abstract class TransactionsRemoteDataSource {
  /// Create a transaction (transfer/payment)
  Future<TransactionModel> createTransaction({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required String description,
    required String category,
  });

  /// Get transactions list with filters
  Future<List<TransactionModel>> getTransactions({
    String? accountId,
    String? category,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get spending analysis by category
  Future<SpendingAnalysisModel> getSpendingAnalysis({
    required int periodMonths,
  });

  /// Get single transaction by ID
  Future<TransactionModel> getTransaction(String transactionId);
}

/// Implementation of transactions remote data source
class TransactionsRemoteDataSourceImpl implements TransactionsRemoteDataSource {
  final HttpClient _httpClient;

  TransactionsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<TransactionModel> createTransaction({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required String description,
    required String category,
  }) async {
    return await _httpClient.post(
      '/transactions/',
      data: {
        'from_account_id': fromAccountId,
        'to_account_id': toAccountId,
        'amount': amount,
        'description': description,
        'category': category,
      },
      fromJson: (data) => TransactionModel.fromJson(data),
    );
  }

  @override
  Future<List<TransactionModel>> getTransactions({
    String? accountId,
    String? category,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final queryParams = <String, dynamic>{};
    if (accountId != null) queryParams['account_id'] = accountId;
    if (category != null) queryParams['category'] = category;
    if (status != null) queryParams['status'] = status;
    if (startDate != null)
      queryParams['start_date'] = startDate.toIso8601String();
    if (endDate != null) queryParams['end_date'] = endDate.toIso8601String();

    return await _httpClient.get(
      '/transactions/',
      queryParameters: queryParams,
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => TransactionModel.fromJson(json)).toList();
        }
        return [];
      },
    );
  }

  @override
  Future<SpendingAnalysisModel> getSpendingAnalysis({
    required int periodMonths,
  }) async {
    return await _httpClient.get(
      '/transactions/spending-analysis',
      queryParameters: {'period_months': periodMonths},
      fromJson: (data) => SpendingAnalysisModel.fromJson(data),
    );
  }

  @override
  Future<TransactionModel> getTransaction(String transactionId) async {
    return await _httpClient.get(
      '/transactions/$transactionId',
      fromJson: (data) => TransactionModel.fromJson(data),
    );
  }
}
