import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import '../entities/transaction.dart';

/// Abstract repository for transactions operations
abstract class TransactionsRepository {
  /// Create a transaction (transfer/payment)
  Future<Either<Failure, Transaction>> createTransaction({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required String description,
    required String category,
  });

  /// Get transactions list with filters
  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get spending analysis by category
  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis({
    required int periodMonths,
  });

  /// Get single transaction by ID
  Future<Either<Failure, Transaction>> getTransaction(String transactionId);
}
