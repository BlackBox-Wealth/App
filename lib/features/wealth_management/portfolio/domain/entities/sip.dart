class Sip {
  final String id;
  final String userId;
  final String accountId;
  final String name;
  final String fundName;
  final String fundCategory;
  final double amount;
  final String frequency;
  final String status;
  final String startDate;
  final String? nextInstallment;
  final double totalInvested;
  final double currentValue;
  final double profitLoss;
  final double profitLossPct;
  final int installmentsCount;
  final double stepUpPct;
  final String? goalId;
  final String riskLevel;
  final String createdAt;

  const Sip({
    required this.id,
    required this.userId,
    required this.accountId,
    required this.name,
    required this.fundName,
    required this.fundCategory,
    required this.amount,
    required this.frequency,
    required this.status,
    required this.startDate,
    this.nextInstallment,
    required this.totalInvested,
    required this.currentValue,
    required this.profitLoss,
    required this.profitLossPct,
    required this.installmentsCount,
    required this.stepUpPct,
    this.goalId,
    required this.riskLevel,
    required this.createdAt,
  });
}
