import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/transaction.dart';

abstract class TransactionsRepository {
  Future<Either<Failure, Transaction>> createTransaction({
    required String accountId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    String? toAccountId,
  });

  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    int? days,
    int limit,
    int skip,
  });

  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis({int months});

  Future<Either<Failure, Transaction>> getTransaction(String transactionId);
}
