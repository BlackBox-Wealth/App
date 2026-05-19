import '../../../../../core/network/http_client.dart';
import '../models/transaction_model.dart';

abstract class TransactionsRemoteDataSource {
  Future<TransactionModel> createTransaction({
    required String accountId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    String? toAccountId,
  });

  Future<List<TransactionModel>> getTransactions({
    String? accountId,
    String? category,
    int? days,
    int limit,
    int skip,
  });

  Future<SpendingAnalysisModel> getSpendingAnalysis({int months});

  Future<TransactionModel> getTransaction(String transactionId);
}

class TransactionsRemoteDataSourceImpl implements TransactionsRemoteDataSource {
  final HttpClient _httpClient;

  TransactionsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<TransactionModel> createTransaction({
    required String accountId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    String? toAccountId,
  }) async {
    final data = <String, dynamic>{
      'account_id': accountId,
      'amount': amount,
      'transaction_type': transactionType,
      'category': category,
      'description': description,
    };
    if (toAccountId != null) data['to_account_id'] = toAccountId;

    return await _httpClient.post(
      '/transactions/',
      data: data,
      fromJson: (data) => TransactionModel.fromJson(data),
    );
  }

  @override
  Future<List<TransactionModel>> getTransactions({
    String? accountId,
    String? category,
    int? days,
    int limit = 50,
    int skip = 0,
  }) async {
    final queryParams = <String, dynamic>{'limit': limit, 'skip': skip};
    if (accountId != null) queryParams['account_id'] = accountId;
    if (category != null) queryParams['category'] = category;
    if (days != null) queryParams['days'] = days;

    return await _httpClient.get(
      '/transactions/',
      queryParameters: queryParams,
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => TransactionModel.fromJson(json)).toList();
        }
        return <TransactionModel>[];
      },
    );
  }

  @override
  Future<SpendingAnalysisModel> getSpendingAnalysis({int months = 3}) async {
    return await _httpClient.get(
      '/transactions/spending-analysis',
      queryParameters: {'months': months},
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
