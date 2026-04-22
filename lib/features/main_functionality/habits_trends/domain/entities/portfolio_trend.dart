import 'package:freezed_annotation/freezed_annotation.dart';

part 'portfolio_trend.freezed.dart';

/// Portfolio performance trend data
@freezed
abstract class PortfolioTrend with _$PortfolioTrend {
  const factory PortfolioTrend({
    required String id,
    required String userId,
    required DateTime date,
    required double portfolioValue,
    required double investedAmount,
    required double gains,
    required double returnsPercent,
    required Map<String, double> assetAllocation,
    required Map<String, double> categoryReturns,
    required double xirr, // annualized return
    required String volatility, // low, medium, high
  }) = _PortfolioTrend;

  const PortfolioTrend._();

  /// Calculate gain/loss
  double get gainLoss => portfolioValue - investedAmount;

  /// Whether portfolio is in profit
  bool get isInProfit => gains >= 0;
}
