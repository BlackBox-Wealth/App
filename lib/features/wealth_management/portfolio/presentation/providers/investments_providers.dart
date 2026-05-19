import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import '../../data/datasources/investments_remote_datasource.dart';
import '../../data/repositories/investments_repository_impl.dart';
import '../../domain/entities/investment.dart';
import '../../domain/entities/investment_goal.dart';
import '../../domain/entities/sip.dart';
import '../../domain/repositories/investments_repository.dart';

final investmentsRemoteDataSourceProvider =
    Provider<InvestmentsRemoteDataSource>((ref) {
  return InvestmentsRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final investmentsRepositoryProvider = Provider<InvestmentsRepository>((ref) {
  return InvestmentsRepositoryImpl(
    remoteDataSource: ref.watch(investmentsRemoteDataSourceProvider),
  );
});

// ─── Investments ─────────────────────────────────────────────────────────────

class InvestmentsNotifier extends AsyncNotifier<List<Investment>> {
  late InvestmentsRepository _repo;

  @override
  Future<List<Investment>> build() async {
    _repo = ref.watch(investmentsRepositoryProvider);
    final result = await _repo.getInvestments();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<Either<Failure, Investment>> createInvestment({
    required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
  }) async {
    final result = await _repo.createInvestment(
      investmentType: investmentType,
      symbol: symbol,
      amount: amount,
      quantity: quantity,
    );
    result.fold(
      (_) {},
      (investment) {
        final current = state.maybeWhen(data: (d) => d, orElse: () => <Investment>[]);
        state = AsyncValue.data([...current, investment]);
      },
    );
    return result;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getInvestments();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final investmentsProvider =
    AsyncNotifierProvider<InvestmentsNotifier, List<Investment>>(
  () => InvestmentsNotifier(),
);

// ─── Portfolio ────────────────────────────────────────────────────────────────

final portfolioProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(investmentsRepositoryProvider);
  final result = await repo.getPortfolio();
  return result.fold((f) => throw AppException(f), (data) => data);
});

// ─── Stocks ───────────────────────────────────────────────────────────────────

final stocksProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(investmentsRepositoryProvider);
  final result = await repo.getStocks();
  return result.fold((f) => throw AppException(f), (data) => data);
});

// ─── Goals ────────────────────────────────────────────────────────────────────

class InvestmentGoalsNotifier extends AsyncNotifier<List<InvestmentGoal>> {
  late InvestmentsRepository _repo;

  @override
  Future<List<InvestmentGoal>> build() async {
    _repo = ref.watch(investmentsRepositoryProvider);
    final result = await _repo.getGoals();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<Either<Failure, dynamic>> createGoal({
    required String name,
    required double targetAmount,
    required double currentAmount,
    required String deadline,
    required List<String> fundingChannels,
  }) async {
    final result = await _repo.createGoal(
      name: name,
      targetAmount: targetAmount,
      currentAmount: currentAmount,
      deadline: deadline,
      fundingChannels: fundingChannels,
    );
    if (result.isRight()) ref.invalidateSelf();
    return result;
  }

  Future<Either<Failure, void>> deleteGoal(String goalId) async {
    final result = await _repo.deleteGoal(goalId);
    result.fold(
      (_) {},
      (_) {
        final current = state.maybeWhen(data: (d) => d, orElse: () => <InvestmentGoal>[]);
        state = AsyncValue.data(current.where((g) => g.id != goalId).toList());
      },
    );
    return result;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getGoals();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final investmentGoalsProvider =
    AsyncNotifierProvider<InvestmentGoalsNotifier, List<InvestmentGoal>>(
  () => InvestmentGoalsNotifier(),
);

// ─── SIPs ─────────────────────────────────────────────────────────────────────

class SipsNotifier extends AsyncNotifier<List<Sip>> {
  late InvestmentsRepository _repo;

  @override
  Future<List<Sip>> build() async {
    _repo = ref.watch(investmentsRepositoryProvider);
    final result = await _repo.getSips();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<Either<Failure, Sip>> createSip({
    required String name,
    required String fundName,
    required String fundCategory,
    required double amount,
    required String frequency,
    required String startDate,
    required String accountId,
    double stepUpPct = 0,
    String? goalId,
  }) async {
    final result = await _repo.createSip(
      name: name,
      fundName: fundName,
      fundCategory: fundCategory,
      amount: amount,
      frequency: frequency,
      startDate: startDate,
      accountId: accountId,
      stepUpPct: stepUpPct,
      goalId: goalId,
    );
    result.fold(
      (_) {},
      (sip) {
        final current = state.maybeWhen(data: (d) => d, orElse: () => <Sip>[]);
        state = AsyncValue.data([...current, sip]);
      },
    );
    return result;
  }

  Future<Either<Failure, Sip>> updateSip(
    String sipId, {
    double? amount,
    String? frequency,
    String? status,
    double? stepUpPct,
  }) async {
    final result = await _repo.updateSip(
      sipId,
      amount: amount,
      frequency: frequency,
      status: status,
      stepUpPct: stepUpPct,
    );
    result.fold(
      (_) {},
      (updated) {
        final current = state.maybeWhen(data: (d) => d, orElse: () => <Sip>[]);
        state = AsyncValue.data(
          current.map((s) => s.id == sipId ? updated : s).toList(),
        );
      },
    );
    return result;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getSips();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final sipsProvider = AsyncNotifierProvider<SipsNotifier, List<Sip>>(
  () => SipsNotifier(),
);

// ─── First-Time Tips ──────────────────────────────────────────────────────────

final firstTimeTipsProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(investmentsRepositoryProvider);
  final result = await repo.getFirstTimeTips();
  return result.fold((f) => throw AppException(f), (data) => data);
});

// ─── Mark Invested ────────────────────────────────────────────────────────────

final markInvestedProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(investmentsRepositoryProvider);
  final result = await repo.markInvested();
  return result.fold((f) => throw AppException(f), (data) => data);
});
