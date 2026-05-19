class Budget {
  final String id;
  final String userId;
  final String category;
  final double amountLimit;
  final double currentSpent;
  final double remaining;
  final String period;
  final String status;
  final String createdAt;

  const Budget({
    required this.id,
    required this.userId,
    required this.category,
    required this.amountLimit,
    required this.currentSpent,
    required this.remaining,
    required this.period,
    required this.status,
    required this.createdAt,
  });
}
