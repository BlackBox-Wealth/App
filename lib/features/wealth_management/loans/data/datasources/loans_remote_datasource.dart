import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/core/network/api_registry.dart';
import '../models/loan_model.dart';

abstract class LoansRemoteDataSource {
  Future<dynamic> applyLoan({
    required String loanType,
    required double amount,
    required int tenureMonths,
    required String purpose,
  });
  Future<List<LoanModel>> getLoans();
  Future<LoanModel> getLoanById(String loanId);
}

class LoansRemoteDataSourceImpl implements LoansRemoteDataSource {
  final HttpClient _httpClient;

  LoansRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> applyLoan({
    required String loanType,
    required double amount,
    required int tenureMonths,
    required String purpose,
  }) async {
    return _httpClient.post(
      ApiEndpoints.applyLoan,
      data: {
        'loan_type': loanType,
        'amount': amount,
        'tenure_months': tenureMonths,
        'purpose': purpose,
      },
      fromJson: (data) => data,
    );
  }

  @override
  Future<List<LoanModel>> getLoans() async {
    return _httpClient.get(
      ApiEndpoints.loans,
      fromJson: (data) => (data as List)
          .map((e) => LoanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<LoanModel> getLoanById(String loanId) async {
    return _httpClient.get(
      ApiEndpoints.loanById(loanId),
      fromJson: (data) => LoanModel.fromJson(data as Map<String, dynamic>),
    );
  }
}
