class Investment {
  final String id;
  final String userId;
  final String investmentType;
  final String symbol;
  final double amount;
  final double quantity;
  final double buyPrice;
  final double currentPrice;
  final double currentValue;
  final double profitLoss;
  final double profitLossPct;
  final String createdAt;

  const Investment({
    required this.id,
    required this.userId,
    required this.investmentType,
    required this.symbol,
    required this.amount,
    required this.quantity,
    required this.buyPrice,
    required this.currentPrice,
    required this.currentValue,
    required this.profitLoss,
    required this.profitLossPct,
    required this.createdAt,
  });
}
