import '../../../../../core/network/api_registry.dart';
import '../../../../../core/network/http_client.dart';

abstract class CreditRemoteDataSource {
  Future<dynamic> getCreditScore();
}

class CreditRemoteDataSourceImpl implements CreditRemoteDataSource {
  final HttpClient _httpClient;

  CreditRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> getCreditScore() =>
      _httpClient.get(ApiEndpoints.creditScore, fromJson: (d) => d);
}
