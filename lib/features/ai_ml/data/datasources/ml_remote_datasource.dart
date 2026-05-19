import '../../../../core/network/api_registry.dart';
import '../../../../core/network/http_client.dart';

abstract class MlRemoteDataSource {
  Future<dynamic> getRecommendations();
  Future<dynamic> fraudCheck({
    required double amount,
    required String transactionType,
    required String category,
    required int accountAgeDays,
    String? merchantId,
    String? merchantName,
    String? channel,
  });
  Future<dynamic> behaviorAnomaly({
    required Map<String, double> behaviorData,
    required String email,
  });
  Future<dynamic> forecastCashflow({required int days});
  Future<dynamic> getSpendingInsights();
  Future<dynamic> getAccountInsights();
  Future<dynamic> getSipInsights();
  Future<dynamic> getAssetInsights();
  Future<dynamic> getLoanInsights();
  Future<dynamic> whatifScenario({
    required String scenarioType,
    String? customQuery,
  });
  Future<dynamic> chatbot({required String message});
  Future<dynamic> classifyTransaction({required String text});
  Future<dynamic> voiceAgent({required String message});
  Future<dynamic> m2Predict({required String text});
}

class MlRemoteDataSourceImpl implements MlRemoteDataSource {
  final HttpClient _httpClient;

  MlRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> getRecommendations() =>
      _httpClient.get(ApiEndpoints.mlRecommendations, fromJson: (d) => d);

  @override
  Future<dynamic> fraudCheck({
    required double amount,
    required String transactionType,
    required String category,
    required int accountAgeDays,
    String? merchantId,
    String? merchantName,
    String? channel,
  }) =>
      _httpClient.post(
        ApiEndpoints.mlFraudCheck,
        data: {
          'amount': amount,
          'transaction_type': transactionType,
          'category': category,
          'account_age_days': accountAgeDays,
          if (merchantId != null) 'merchant_id': merchantId,
          if (merchantName != null) 'merchant_name': merchantName,
          if (channel != null) 'channel': channel,
        },
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> behaviorAnomaly({
    required Map<String, double> behaviorData,
    required String email,
  }) =>
      _httpClient.post(
        ApiEndpoints.mlBehaviorAnomaly,
        data: {'behavior_data': behaviorData, 'email': email},
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> forecastCashflow({required int days}) =>
      _httpClient.post(
        ApiEndpoints.mlForecastCashflow,
        data: {'days': days},
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> getSpendingInsights() =>
      _httpClient.get(ApiEndpoints.mlSpendingInsights, fromJson: (d) => d);

  @override
  Future<dynamic> getAccountInsights() =>
      _httpClient.get(ApiEndpoints.mlAccountInsights, fromJson: (d) => d);

  @override
  Future<dynamic> getSipInsights() =>
      _httpClient.get(ApiEndpoints.mlSipInsights, fromJson: (d) => d);

  @override
  Future<dynamic> getAssetInsights() =>
      _httpClient.get(ApiEndpoints.mlAssetInsights, fromJson: (d) => d);

  @override
  Future<dynamic> getLoanInsights() =>
      _httpClient.get(ApiEndpoints.mlLoanInsights, fromJson: (d) => d);

  @override
  Future<dynamic> whatifScenario({
    required String scenarioType,
    String? customQuery,
  }) =>
      _httpClient.post(
        ApiEndpoints.mlWhatifScenario,
        data: {
          'scenario_type': scenarioType,
          if (customQuery != null) 'custom_query': customQuery,
        },
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> chatbot({required String message}) =>
      _httpClient.post(
        ApiEndpoints.mlChatbot,
        data: {'message': message},
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> classifyTransaction({required String text}) =>
      _httpClient.post(
        ApiEndpoints.mlClassifyTransaction,
        data: {'text': text},
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> voiceAgent({required String message}) =>
      _httpClient.post(
        ApiEndpoints.mlVoiceAgent,
        data: {'message': message},
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> m2Predict({required String text}) =>
      _httpClient.post(
        ApiEndpoints.mlM2Predict,
        data: {'text': text},
        fromJson: (d) => d,
      );
}
