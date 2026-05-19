import '../../../../core/network/api_registry.dart';
import '../../../../core/network/http_client.dart';

abstract class RiskRemoteDataSource {
  Future<dynamic> getRiskSummary();
}

class RiskRemoteDataSourceImpl implements RiskRemoteDataSource {
  final HttpClient _client;

  RiskRemoteDataSourceImpl(this._client);

  @override
  Future<dynamic> getRiskSummary() async {
    final response = await _client.get(ApiEndpoints.riskSummary);
    return response.data;
  }
}
