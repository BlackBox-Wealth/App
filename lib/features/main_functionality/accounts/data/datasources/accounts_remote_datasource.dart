import '../../../../../core/network/http_client.dart';
import '../models/account_model.dart';

/// Abstract interface for accounts remote data source
abstract class AccountsRemoteDataSource {
  /// Create a customer account
  Future<AccountModel> createAccount({
    required String accountType,
    required String bankName,
    required String currency,
    required double initialDeposit,
  });

  /// List customer's accounts
  Future<List<AccountModel>> getAccounts();

  /// Get single account by ID
  Future<AccountModel> getAccount(String accountId);

  /// Link external bank account
  Future<AccountModel> linkExternalAccount({
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  });

  /// Delete an account
  Future<void> deleteAccount(String accountId);

  /// Freeze an account
  Future<String> freezeAccount(String accountId);

  /// Unfreeze an account
  Future<String> unfreezeAccount(String accountId);
}

/// Implementation of accounts remote data source
class AccountsRemoteDataSourceImpl implements AccountsRemoteDataSource {
  final HttpClient _httpClient;

  AccountsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<AccountModel> createAccount({
    required String accountType,
    required String bankName,
    required String currency,
    required double initialDeposit,
  }) async {
    return await _httpClient.post(
      '/accounts/',
      data: {
        'account_type': accountType,
        'bank_name': bankName,
        'currency': currency,
        'initial_deposit': initialDeposit,
      },
      fromJson: (data) => AccountModel.fromJson(data),
    );
  }

  @override
  Future<List<AccountModel>> getAccounts() async {
    return await _httpClient.get(
      '/accounts/',
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => AccountModel.fromJson(json)).toList();
        }
        return [];
      },
    );
  }

  @override
  Future<AccountModel> getAccount(String accountId) async {
    return await _httpClient.get(
      '/accounts/$accountId',
      fromJson: (data) => AccountModel.fromJson(data),
    );
  }

  @override
  Future<AccountModel> linkExternalAccount({
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  }) async {
    return await _httpClient.post(
      '/accounts/link-external',
      data: {
        'bank_name': bankName,
        'account_number': accountNumber,
        'ifsc_code': ifscCode,
        'account_holder_name': accountHolderName,
      },
      fromJson: (data) => AccountModel.fromJson(data),
    );
  }

  @override
  Future<void> deleteAccount(String accountId) async {
    await _httpClient.delete(
      '/accounts/$accountId',
      fromJson: (_) {},
    );
  }

  @override
  Future<String> freezeAccount(String accountId) async {
    return await _httpClient.put(
      '/accounts/$accountId/freeze',
      fromJson: (data) => data.toString(),
    );
  }

  @override
  Future<String> unfreezeAccount(String accountId) async {
    return await _httpClient.put(
      '/accounts/$accountId/unfreeze',
      fromJson: (data) => data.toString(),
    );
  }
}
