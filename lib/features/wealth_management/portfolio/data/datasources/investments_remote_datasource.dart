import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/core/network/api_registry.dart';
import '../models/investment_model.dart';
import '../models/investment_goal_model.dart';
import '../models/sip_model.dart';

abstract class InvestmentsRemoteDataSource {
  Future<List<InvestmentModel>> getInvestments();
  Future<InvestmentModel> createInvestment({
    required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
  });
  Future<dynamic> getPortfolio();
  Future<dynamic> getStocks();
  Future<List<InvestmentGoalModel>> getGoals();
  Future<dynamic> createGoal({
    required String name,
    required double targetAmount,
    required double currentAmount,
    required String deadline,
    required List<String> fundingChannels,
  });
  Future<void> deleteGoal(String goalId);
  Future<List<SipModel>> getSips();
  Future<SipModel> createSip({
    required String name,
    required String fundName,
    required String fundCategory,
    required double amount,
    required String frequency,
    required String startDate,
    required String accountId,
    double stepUpPct,
    String? goalId,
  });
  Future<SipModel> updateSip(
    String sipId, {
    double? amount,
    String? frequency,
    String? status,
    double? stepUpPct,
  });
  Future<dynamic> getFirstTimeTips();
  Future<dynamic> markInvested();
}

class InvestmentsRemoteDataSourceImpl implements InvestmentsRemoteDataSource {
  final HttpClient _httpClient;

  InvestmentsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<List<InvestmentModel>> getInvestments() async {
    return _httpClient.get(
      ApiEndpoints.investments,
      fromJson: (data) => (data as List)
          .map((e) => InvestmentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<InvestmentModel> createInvestment({
    required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
  }) async {
    return _httpClient.post(
      ApiEndpoints.investments,
      data: {
        'investment_type': investmentType,
        'symbol': symbol,
        'amount': amount,
        'quantity': quantity,
      },
      fromJson: (data) => InvestmentModel.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<dynamic> getPortfolio() async {
    return _httpClient.get(
      ApiEndpoints.investmentsPortfolio,
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> getStocks() async {
    return _httpClient.get(
      ApiEndpoints.investmentsStocks,
      fromJson: (data) => data,
    );
  }

  @override
  Future<List<InvestmentGoalModel>> getGoals() async {
    return _httpClient.get(
      ApiEndpoints.investmentsGoals,
      fromJson: (data) {
        if (data is List) {
          return data
              .map((e) => InvestmentGoalModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return <InvestmentGoalModel>[];
      },
    );
  }

  @override
  Future<dynamic> createGoal({
    required String name,
    required double targetAmount,
    required double currentAmount,
    required String deadline,
    required List<String> fundingChannels,
  }) async {
    return _httpClient.post(
      ApiEndpoints.investmentsGoals,
      data: {
        'name': name,
        'target_amount': targetAmount,
        'current_amount': currentAmount,
        'deadline': deadline,
        'funding_channels': fundingChannels,
      },
      fromJson: (data) => data,
    );
  }

  @override
  Future<void> deleteGoal(String goalId) async {
    await _httpClient.delete(
      '${ApiEndpoints.investmentsGoals}/$goalId',
      fromJson: (_) {},
    );
  }

  @override
  Future<List<SipModel>> getSips() async {
    return _httpClient.get(
      ApiEndpoints.investmentsSips,
      fromJson: (data) => (data as List)
          .map((e) => SipModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<SipModel> createSip({
    required String name,
    required String fundName,
    required String fundCategory,
    required double amount,
    required String frequency,
    required String startDate,
    required String accountId,
    double stepUpPct = 0,
    String? goalId,
  }) async {
    return _httpClient.post(
      ApiEndpoints.investmentsSips,
      data: {
        'name': name,
        'fund_name': fundName,
        'fund_category': fundCategory,
        'amount': amount,
        'frequency': frequency,
        'start_date': startDate,
        'account_id': accountId,
        'step_up_pct': stepUpPct,
        if (goalId != null) 'goal_id': goalId,
      },
      fromJson: (data) => SipModel.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<SipModel> updateSip(
    String sipId, {
    double? amount,
    String? frequency,
    String? status,
    double? stepUpPct,
  }) async {
    return _httpClient.patch(
      ApiEndpoints.investmentsSipById(sipId),
      data: {
        if (amount != null) 'amount': amount,
        if (frequency != null) 'frequency': frequency,
        if (status != null) 'status': status,
        if (stepUpPct != null) 'step_up_pct': stepUpPct,
      },
      fromJson: (data) => SipModel.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<dynamic> getFirstTimeTips() async {
    return _httpClient.get(
      ApiEndpoints.investmentsFirstTimeTips,
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> markInvested() async {
    return _httpClient.post(
      ApiEndpoints.investmentsMarkInvested,
      fromJson: (data) => data,
    );
  }
}
