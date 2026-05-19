class Asset {
  final String id;
  final String userId;
  final String name;
  final String assetType;
  final double purchasePrice;
  final double currentValuation;
  final double appreciation;
  final double appreciationPct;
  final String purchaseDate;
  final String? description;
  final String createdAt;

  const Asset({
    required this.id,
    required this.userId,
    required this.name,
    required this.assetType,
    required this.purchasePrice,
    required this.currentValuation,
    required this.appreciation,
    required this.appreciationPct,
    required this.purchaseDate,
    this.description,
    required this.createdAt,
  });
}

class NetWorthSummary {
  final double liquidCash;
  final double investments;
  final double physicalAssets;
  final double totalNetWorth;
  final Map<String, dynamic> assetDistribution;

  const NetWorthSummary({
    required this.liquidCash,
    required this.investments,
    required this.physicalAssets,
    required this.totalNetWorth,
    required this.assetDistribution,
  });
}
