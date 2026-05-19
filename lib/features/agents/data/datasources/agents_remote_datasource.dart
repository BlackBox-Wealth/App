import '../../../../core/network/api_registry.dart';
import '../../../../core/network/http_client.dart';

abstract class AgentsRemoteDataSource {
  Future<dynamic> chatWithAdvisor(Map<String, dynamic> request);
  Future<dynamic> chatWithTeacher(Map<String, dynamic> request);
}

class AgentsRemoteDataSourceImpl implements AgentsRemoteDataSource {
  final HttpClient _client;

  AgentsRemoteDataSourceImpl(this._client);

  @override
  Future<dynamic> chatWithAdvisor(Map<String, dynamic> request) async {
    final response = await _client.post(ApiEndpoints.agentsAdvisor, data: request);
    return response.data;
  }

  @override
  Future<dynamic> chatWithTeacher(Map<String, dynamic> request) async {
    final response = await _client.post(ApiEndpoints.agentsTeacher, data: request);
    return response.data;
  }
}
