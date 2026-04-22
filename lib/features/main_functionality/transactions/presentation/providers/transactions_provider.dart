import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/core/network/http_client.dart';
import 'package:secure_wealth_guardian/features/main_functionality/transactions/data/datasources/transactions_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/main_functionality/transactions/data/repositories/transactions_repository_impl.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transactions_repository.dart';

// HTTP Client provider (shared)
final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

// Transactions Remote Data Source provider
final transactionsRemoteDataSourceProvider =
    Provider<TransactionsRemoteDataSource>((ref) {
      final httpClient = ref.watch(httpClientProvider);
      return TransactionsRemoteDataSourceImpl(httpClient);
    });

// Transactions Repository provider
final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  final remoteDataSource = ref.watch(transactionsRemoteDataSourceProvider);
  return TransactionsRepositoryImpl(remoteDataSource: remoteDataSource);
});

/// State notifier for managing transactions list
class TransactionsListNotifier extends AsyncNotifier<List<Transaction>> {
  late TransactionsRepository _transactionsRepository;

  @override
  Future<List<Transaction>> build() async {
    _transactionsRepository = ref.watch(transactionsRepositoryProvider);
    // Load transactions on app start
    final result = await _transactionsRepository.getTransactions();
    return result.fold((Failure failure) {
      throw AppException(failure);
    }, (transactions) => transactions);
  }

  /// Refresh transactions list
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _transactionsRepository.getTransactions();
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (transactions) => AsyncValue.data(transactions),
    );
  }

  /// Get transactions with filters
  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    return await _transactionsRepository.getTransactions(
      accountId: accountId,
      category: category,
      status: status,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Create new transaction
  Future<Either<Failure, Transaction>> createTransaction({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required String description,
    required String category,
  }) async {
    final result = await _transactionsRepository.createTransaction(
      fromAccountId: fromAccountId,
      toAccountId: toAccountId,
      amount: amount,
      description: description,
      category: category,
    );

    result.fold(
      (failure) {
        // Keep current state on error
      },
      (transaction) {
        // Add new transaction to list (insert at beginning)
        final current = state.maybeWhen(
          data: (transactions) => transactions,
          orElse: () => <Transaction>[],
        );
        state = AsyncValue.data([transaction, ...current]);
      },
    );

    return result;
  }
}

/// Provider for transactions list
final transactionsListProvider =
    AsyncNotifierProvider<TransactionsListNotifier, List<Transaction>>(
      () => TransactionsListNotifier(),
    );

/// State notifier for managing spending analysis
class SpendingAnalysisNotifier extends AsyncNotifier<SpendingAnalysis?> {
  late TransactionsRepository _transactionsRepository;

  @override
  Future<SpendingAnalysis?> build() async {
    _transactionsRepository = ref.watch(transactionsRepositoryProvider);
    // Load spending analysis for last 6 months on app start
    final result = await _transactionsRepository.getSpendingAnalysis(
      periodMonths: 6,
    );
    return result.fold((failure) => null, (analysis) => analysis);
  }

  /// Refresh spending analysis for specific period
  Future<void> refresh({int periodMonths = 6}) async {
    state = const AsyncValue.loading();
    final result = await _transactionsRepository.getSpendingAnalysis(
      periodMonths: periodMonths,
    );
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (analysis) => AsyncValue.data(analysis),
    );
  }
}

/// Provider for spending analysis
final spendingAnalysisProvider =
    AsyncNotifierProvider<SpendingAnalysisNotifier, SpendingAnalysis?>(
      () => SpendingAnalysisNotifier(),
    );

/// State notifier for managing single transaction
class SingleTransactionNotifier extends AsyncNotifier<Transaction?> {
  final String transactionId;
  late TransactionsRepository _transactionsRepository;

  SingleTransactionNotifier(this.transactionId);

  @override
  Future<Transaction?> build() async {
    _transactionsRepository = ref.watch(transactionsRepositoryProvider);
    final result = await _transactionsRepository.getTransaction(transactionId);
    return result.fold((Failure failure) => null, (transaction) => transaction);
  }

  /// Refresh transaction details
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _transactionsRepository.getTransaction(transactionId);
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (transaction) => AsyncValue.data(transaction),
    );
  }
}

/// Provider for single transaction by ID
final singleTransactionProvider = AsyncNotifierProvider.autoDispose
    .family<SingleTransactionNotifier, Transaction?, String>(
      (arg) => SingleTransactionNotifier(arg),
    );
