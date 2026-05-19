/// Domain entity for Transaction
class Transaction {
  final String id;
  final String accountId;
  final String userId;
  final double amount;
  final String transactionType; // 'debit', 'credit'
  final String category;
  final String description;
  final String status; // 'completed', 'pending', 'failed'
  final double riskScore;
  final String? budgetAlert;
  final DateTime createdAt;
  final String? toAccountId;

  const Transaction({
    required this.id,
    required this.accountId,
    required this.userId,
    required this.amount,
    required this.transactionType,
    required this.category,
    required this.description,
    required this.status,
    required this.riskScore,
    this.budgetAlert,
    required this.createdAt,
    this.toAccountId,
  });

  Transaction copyWith({
    String? id,
    String? accountId,
    String? userId,
    double? amount,
    String? transactionType,
    String? category,
    String? description,
    String? status,
    double? riskScore,
    String? budgetAlert,
    DateTime? createdAt,
    String? toAccountId,
  }) {
    return Transaction(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      transactionType: transactionType ?? this.transactionType,
      category: category ?? this.category,
      description: description ?? this.description,
      status: status ?? this.status,
      riskScore: riskScore ?? this.riskScore,
      budgetAlert: budgetAlert ?? this.budgetAlert,
      createdAt: createdAt ?? this.createdAt,
      toAccountId: toAccountId ?? this.toAccountId,
    );
  }

  @override
  String toString() =>
      'Transaction(id: $id, accountId: $accountId, userId: $userId, '
      'amount: $amount, transactionType: $transactionType, category: $category, '
      'description: $description, status: $status, riskScore: $riskScore, '
      'createdAt: $createdAt, toAccountId: $toAccountId)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Transaction &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          accountId == other.accountId &&
          userId == other.userId &&
          amount == other.amount &&
          transactionType == other.transactionType &&
          category == other.category &&
          description == other.description &&
          status == other.status &&
          riskScore == other.riskScore &&
          budgetAlert == other.budgetAlert &&
          createdAt == other.createdAt &&
          toAccountId == other.toAccountId;

  @override
  int get hashCode =>
      id.hashCode ^
      accountId.hashCode ^
      userId.hashCode ^
      amount.hashCode ^
      transactionType.hashCode ^
      category.hashCode ^
      description.hashCode ^
      status.hashCode ^
      riskScore.hashCode ^
      budgetAlert.hashCode ^
      createdAt.hashCode ^
      toAccountId.hashCode;
}

/// Domain entity for Spending Analysis
class SpendingAnalysis {
  final int periodMonths;
  final double totalSpent;
  final List<CategorySpending> categories;

  const SpendingAnalysis({
    required this.periodMonths,
    required this.totalSpent,
    required this.categories,
  });

  @override
  String toString() =>
      'SpendingAnalysis(periodMonths: $periodMonths, totalSpent: $totalSpent, '
      'categories: $categories)';
}

/// Domain entity for Category Spending
class CategorySpending {
  final String category;
  final double total;
  final int count;
  final double average;
  final double percentage;

  const CategorySpending({
    required this.category,
    required this.total,
    required this.count,
    required this.average,
    required this.percentage,
  });

  @override
  String toString() =>
      'CategorySpending(category: $category, total: $total, count: $count, '
      'average: $average, percentage: $percentage)';
}
