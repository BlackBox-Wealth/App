import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'portfolio_trend_model.freezed.dart';
part 'portfolio_trend_model.g.dart';

/// Data model for portfolio trends (with JSON serialization)
@freezed
abstract class PortfolioTrendModel with _$PortfolioTrendModel {
  const PortfolioTrendModel._();

  const factory PortfolioTrendModel({
    required String id,
    required String userId,
    required DateTime date,
    required double portfolioValue,
    required double investedAmount,
    required double gains,
    required double returnsPercent,
    required Map<String, double> assetAllocation,
    required Map<String, double> categoryReturns,
    required double xirr,
    required String volatility,
  }) = _PortfolioTrendModel;

  factory PortfolioTrendModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioTrendModelFromJson(json);
}

extension PortfolioTrendModelX on PortfolioTrendModel {
  PortfolioTrend toDomainEntity() {
    return PortfolioTrend(
      id: id,
      userId: userId,
      date: date,
      portfolioValue: portfolioValue,
      investedAmount: investedAmount,
      gains: gains,
      returnsPercent: returnsPercent,
      assetAllocation: assetAllocation,
      categoryReturns: categoryReturns,
      xirr: xirr,
      volatility: volatility,
    );
  }
}
