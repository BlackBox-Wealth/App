class Loan {
  final String id;
  final String loanType;
  final double amount;
  final int tenureMonths;
  final String purpose;
  final String status;
  final String createdAt;

  const Loan({
    required this.id,
    required this.loanType,
    required this.amount,
    required this.tenureMonths,
    required this.purpose,
    required this.status,
    required this.createdAt,
  });
}
