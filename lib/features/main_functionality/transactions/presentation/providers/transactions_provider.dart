import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/features/main_functionality/transactions/data/datasources/transactions_remote_datasource.dart';
import 'package:WealthVault/features/main_functionality/transactions/data/repositories/transactions_repository_impl.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transactions_repository.dart';

final httpClientProvider = Provider<HttpClient>((ref) => HttpClient());

final transactionsRemoteDataSourceProvider =
    Provider<TransactionsRemoteDataSource>((ref) {
      return TransactionsRemoteDataSourceImpl(ref.watch(httpClientProvider));
    });

final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  return TransactionsRepositoryImpl(
    remoteDataSource: ref.watch(transactionsRemoteDataSourceProvider),
  );
});

class TransactionsListNotifier extends AsyncNotifier<List<Transaction>> {
  late TransactionsRepository _repo;

  @override
  Future<List<Transaction>> build() async {
    _repo = ref.watch(transactionsRepositoryProvider);
    final result = await _repo.getTransactions();
    return result.fold((f) => throw AppException(f), (txns) => txns);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getTransactions();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }

  Future<Either<Failure, List<Transaction>>> getTransactions({
    String? accountId,
    String? category,
    int? days,
    int limit = 50,
    int skip = 0,
  }) async {
    return _repo.getTransactions(
      accountId: accountId,
      category: category,
      days: days,
      limit: limit,
      skip: skip,
    );
  }

  Future<Either<Failure, Transaction>> createTransaction({
    required String accountId,
    required double amount,
    required String transactionType,
    required String category,
    required String description,
    String? toAccountId,
  }) async {
    final result = await _repo.createTransaction(
      accountId: accountId,
      amount: amount,
      transactionType: transactionType,
      category: category,
      description: description,
      toAccountId: toAccountId,
    );
    result.fold(
      (_) {},
      (txn) {
        final current = state.maybeWhen(
          data: (list) => list,
          orElse: () => <Transaction>[],
        );
        state = AsyncValue.data([txn, ...current]);
      },
    );
    return result;
  }
}

final transactionsListProvider =
    AsyncNotifierProvider<TransactionsListNotifier, List<Transaction>>(
      TransactionsListNotifier.new,
    );

class SpendingAnalysisNotifier extends AsyncNotifier<SpendingAnalysis?> {
  late TransactionsRepository _repo;

  @override
  Future<SpendingAnalysis?> build() async {
    _repo = ref.watch(transactionsRepositoryProvider);
    final result = await _repo.getSpendingAnalysis();
    return result.fold((_) => null, (a) => a);
  }

  Future<void> refresh({int months = 3}) async {
    state = const AsyncValue.loading();
    final result = await _repo.getSpendingAnalysis(months: months);
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final spendingAnalysisProvider =
    AsyncNotifierProvider<SpendingAnalysisNotifier, SpendingAnalysis?>(
      SpendingAnalysisNotifier.new,
    );

class SingleTransactionNotifier extends AsyncNotifier<Transaction?> {
  final String transactionId;
  late TransactionsRepository _repo;

  SingleTransactionNotifier(this.transactionId);

  @override
  Future<Transaction?> build() async {
    _repo = ref.watch(transactionsRepositoryProvider);
    final result = await _repo.getTransaction(transactionId);
    return result.fold((_) => null, (t) => t);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getTransaction(transactionId);
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final singleTransactionProvider = AsyncNotifierProvider.autoDispose
    .family<SingleTransactionNotifier, Transaction?, String>(
      SingleTransactionNotifier.new,
    );
