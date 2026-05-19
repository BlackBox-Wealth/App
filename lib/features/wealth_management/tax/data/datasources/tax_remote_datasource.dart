import '../../../../../core/network/api_registry.dart';
import '../../../../../core/network/http_client.dart';

abstract class TaxRemoteDataSource {
  Future<dynamic> getTaxSummary();
}

class TaxRemoteDataSourceImpl implements TaxRemoteDataSource {
  final HttpClient _httpClient;

  TaxRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> getTaxSummary() =>
      _httpClient.get(ApiEndpoints.taxSummary, fromJson: (d) => d);
}
