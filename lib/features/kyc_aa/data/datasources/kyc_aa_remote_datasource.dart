import '../../../../core/network/api_registry.dart';
import '../../../../core/network/http_client.dart';

abstract class KycAaRemoteDataSource {
  Future<dynamic> uploadKycDocuments({
    required String aadhaarFront,
    required String aadhaarBack,
    required String pan,
    required String aadhaarNumber,
    required String panNumber,
  });
  Future<dynamic> getKycStatus();
  Future<dynamic> requestConsent();
  Future<dynamic> getConsentStatus({required String consentId});
  Future<dynamic> getAaAccounts();
  Future<dynamic> getAaTransactions({required String accountId});
}

class KycAaRemoteDataSourceImpl implements KycAaRemoteDataSource {
  final HttpClient _httpClient;

  KycAaRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> uploadKycDocuments({
    required String aadhaarFront,
    required String aadhaarBack,
    required String pan,
    required String aadhaarNumber,
    required String panNumber,
  }) =>
      _httpClient.post(
        ApiEndpoints.kycUpload,
        data: {
          'aadhaar_front': aadhaarFront,
          'aadhaar_back': aadhaarBack,
          'pan': pan,
          'aadhaar_number': aadhaarNumber,
          'pan_number': panNumber,
        },
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> getKycStatus() =>
      _httpClient.get(ApiEndpoints.kycStatus, fromJson: (d) => d);

  @override
  Future<dynamic> requestConsent() =>
      _httpClient.post(ApiEndpoints.aaConsentRequest, fromJson: (d) => d);

  @override
  Future<dynamic> getConsentStatus({required String consentId}) =>
      _httpClient.get(
        ApiEndpoints.aaConsentStatus(consentId),
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> getAaAccounts() =>
      _httpClient.get(ApiEndpoints.aaAccounts, fromJson: (d) => d);

  @override
  Future<dynamic> getAaTransactions({required String accountId}) =>
      _httpClient.get(
        ApiEndpoints.aaTransactions(accountId),
        fromJson: (d) => d,
      );
}
