import 'package:riverpod/riverpod.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/datasources/habits_trends_local_datasource.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/datasources/habits_trends_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/repositories/habits_trends_repository_impl.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/financial_insight.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/savings_habit.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/spending_habit.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/trend_data_point.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/usecases/get_financial_insights.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/usecases/get_portfolio_trends.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/usecases/get_savings_habits.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/usecases/get_spending_habits.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/usecases/get_trend_data.dart';

// ============== DATA SOURCES ==============

final habitsRemoteDataSourceProvider = Provider<HabitsTrendsRemoteDataSource>(
  (ref) => HabitsTrendsRemoteDataSourceImpl(),
);

final habitsLocalDataSourceProvider = Provider<HabitsTrendsLocalDataSource>(
  (ref) => HabitsTrendsLocalDataSourceImpl(),
);

// ============== REPOSITORY ==============

final habitsRepositoryProvider = Provider<HabitsTrendsRepository>(
  (ref) {
    return HabitsTrendsRepositoryImpl(
      remoteDataSource: ref.watch(habitsRemoteDataSourceProvider),
      localDataSource: ref.watch(habitsLocalDataSourceProvider),
    );
  },
);

// ============== USE CASES ==============

final getSpendingHabitsProvider = Provider<GetSpendingHabits>(
  (ref) => GetSpendingHabits(ref.watch(habitsRepositoryProvider)),
);

final getSavingsHabitsProvider = Provider<GetSavingsHabits>(
  (ref) => GetSavingsHabits(ref.watch(habitsRepositoryProvider)),
);

final getPortfolioTrendsProvider = Provider<GetPortfolioTrends>(
  (ref) => GetPortfolioTrends(ref.watch(habitsRepositoryProvider)),
);

final getFinancialInsightsProvider = Provider<GetFinancialInsights>(
  (ref) => GetFinancialInsights(ref.watch(habitsRepositoryProvider)),
);

final getTrendDataProvider = Provider<GetTrendData>(
  (ref) => GetTrendData(ref.watch(habitsRepositoryProvider)),
);

// ============== STATE NOTIFIERS ==============

class SpendingHabitsNotifier
    extends StateNotifier<AsyncValue<List<SpendingHabit>>> {
  final GetSpendingHabits getSpendingHabits;
  final String userId;

  SpendingHabitsNotifier({
    required this.getSpendingHabits,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadHabits();
  }

  Future<void> loadHabits({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final now = DateTime.now();
    final start = startDate ?? DateTime(now.year, now.month - 2, 1);
    final end = endDate ?? now;

    state = const AsyncValue.loading();

    final result = await getSpendingHabits(
      userId: userId,
      startDate: start,
      endDate: end,
    );

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (habits) => AsyncValue.data(habits),
    );
  }

  Future<void> refresh() async {
    await loadHabits();
  }
}

final spendingHabitsProvider = StateNotifierProvider.family<
    SpendingHabitsNotifier,
    AsyncValue<List<SpendingHabit>>,
    String>((ref, userId) {
  return SpendingHabitsNotifier(
    getSpendingHabits: ref.watch(getSpendingHabitsProvider),
    userId: userId,
  );
});

class SavingsHabitsNotifier
    extends StateNotifier<AsyncValue<List<SavingsHabit>>> {
  final GetSavingsHabits getSavingsHabits;
  final String userId;

  SavingsHabitsNotifier({
    required this.getSavingsHabits,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadHabits();
  }

  Future<void> loadHabits() async {
    state = const AsyncValue.loading();

    final result = await getSavingsHabits(userId: userId);

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (habits) => AsyncValue.data(habits),
    );
  }

  Future<void> refresh() async {
    await loadHabits();
  }
}

final savingsHabitsProvider = StateNotifierProvider.family<
    SavingsHabitsNotifier,
    AsyncValue<List<SavingsHabit>>,
    String>((ref, userId) {
  return SavingsHabitsNotifier(
    getSavingsHabits: ref.watch(getSavingsHabitsProvider),
    userId: userId,
  );
});

class PortfolioTrendsNotifier
    extends StateNotifier<AsyncValue<List<PortfolioTrend>>> {
  final GetPortfolioTrends getPortfolioTrends;
  final String userId;

  PortfolioTrendsNotifier({
    required this.getPortfolioTrends,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadTrends();
  }

  Future<void> loadTrends({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final now = DateTime.now();
    final start = startDate ?? DateTime(now.year - 1, now.month, 1);
    final end = endDate ?? now;

    state = const AsyncValue.loading();

    final result = await getPortfolioTrends(
      userId: userId,
      startDate: start,
      endDate: end,
    );

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (trends) => AsyncValue.data(trends),
    );
  }

  Future<void> refresh() async {
    await loadTrends();
  }
}

final portfolioTrendsProvider = StateNotifierProvider.family<
    PortfolioTrendsNotifier,
    AsyncValue<List<PortfolioTrend>>,
    String>((ref, userId) {
  return PortfolioTrendsNotifier(
    getPortfolioTrends: ref.watch(getPortfolioTrendsProvider),
    userId: userId,
  );
});

class FinancialInsightsNotifier
    extends StateNotifier<AsyncValue<List<FinancialInsight>>> {
  final GetFinancialInsights getFinancialInsights;
  final String userId;

  FinancialInsightsNotifier({
    required this.getFinancialInsights,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadInsights();
  }

  Future<void> loadInsights() async {
    state = const AsyncValue.loading();

    final result = await getFinancialInsights(userId: userId);

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (insights) => AsyncValue.data(insights),
    );
  }

  Future<void> refresh() async {
    await loadInsights();
  }
}

final financialInsightsProvider = StateNotifierProvider.family<
    FinancialInsightsNotifier,
    AsyncValue<List<FinancialInsight>>,
    String>((ref, userId) {
  return FinancialInsightsNotifier(
    getFinancialInsights: ref.watch(getFinancialInsightsProvider),
    userId: userId,
  );
});

class TrendDataNotifier
    extends StateNotifier<AsyncValue<List<TrendDataPoint>>> {
  final GetTrendData getTrendData;
  final String userId;
  final String trendType;
  final String? category;
  final String? habitId;
  final int months;

  TrendDataNotifier({
    required this.getTrendData,
    required this.userId,
    required this.trendType,
    this.category,
    this.habitId,
    required this.months,
  }) : super(const AsyncValue.loading()) {
    loadTrendData();
  }

  Future<void> loadTrendData() async {
    state = const AsyncValue.loading();

    late final result;

    if (trendType == 'spending' && category != null) {
      result = await getTrendData.getSpendingTrend(
        userId: userId,
        category: category!,
        months: months,
      );
    } else if (trendType == 'savings' && habitId != null) {
      result = await getTrendData.getSavingsTrend(
        userId: userId,
        habitId: habitId!,
        months: months,
      );
    } else if (trendType == 'portfolio') {
      result = await getTrendData.getPortfolioValueTrend(
        userId: userId,
        months: months,
      );
    } else {
      state = const AsyncValue.data([]);
      return;
    }

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (data) => AsyncValue.data(data),
    );
  }

  Future<void> refresh() async {
    await loadTrendData();
  }
}

final trendDataProvider = StateNotifierProvider.family<
    TrendDataNotifier,
    AsyncValue<List<TrendDataPoint>>,
    ({
      String userId,
      String trendType,
      String? category,
      String? habitId,
      int months,
    })>((ref, params) {
  return TrendDataNotifier(
    getTrendData: ref.watch(getTrendDataProvider),
    userId: params.userId,
    trendType: params.trendType,
    category: params.category,
    habitId: params.habitId,
    months: params.months,
  );
});
