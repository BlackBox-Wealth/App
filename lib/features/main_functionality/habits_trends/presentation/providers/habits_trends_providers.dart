import 'package:WealthVault/features/main_functionality/habits_trends/data/datasources/habits_trends_local_datasource.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/datasources/habits_trends_remote_datasource.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/repositories/habits_trends_repository_impl.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/financial_insight.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/savings_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/spending_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/trend_data_point.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/usecases/get_financial_insights.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/usecases/get_portfolio_trends.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/usecases/get_savings_habits.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/usecases/get_spending_habits.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/usecases/get_trend_data.dart';
import 'package:riverpod/riverpod.dart';

// ============== DATA SOURCES ==============

final habitsRemoteDataSourceProvider = Provider<HabitsTrendsRemoteDataSource>(
  (ref) => HabitsTrendsRemoteDataSourceImpl(),
);

final habitsLocalDataSourceProvider = Provider<HabitsTrendsLocalDataSource>(
  (ref) => HabitsTrendsLocalDataSourceImpl(),
);

// ============== REPOSITORY ==============

final habitsRepositoryProvider = Provider<HabitsTrendsRepository>((ref) {
  final impl = HabitsTrendsRepositoryImpl(
    remoteDataSource: ref.watch(habitsRemoteDataSourceProvider),
    localDataSource: ref.watch(habitsLocalDataSourceProvider),
  );
  return impl as HabitsTrendsRepository;
});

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

class SpendingHabitsNotifier extends AsyncNotifier<List<SpendingHabit>> {
  final String userId;
  SpendingHabitsNotifier(this.userId);

  @override
  Future<List<SpendingHabit>> build() async {
    final now = DateTime.now();
    final result = await ref.watch(getSpendingHabitsProvider)(
      userId: userId,
      startDate: DateTime(now.year, now.month - 2, 1),
      endDate: now,
    );
    return result.fold(
      (failure) => throw Exception(failure.message),
      (habits) => habits,
    );
  }

  Future<void> refresh({DateTime? startDate, DateTime? endDate}) async {
    ref.invalidateSelf();
  }
}

final spendingHabitsProvider =
    AsyncNotifierProvider.family<
      SpendingHabitsNotifier,
      List<SpendingHabit>,
      String
    >((arg) => SpendingHabitsNotifier(arg));

class SavingsHabitsNotifier extends AsyncNotifier<List<SavingsHabit>> {
  final String userId;
  SavingsHabitsNotifier(this.userId);

  @override
  Future<List<SavingsHabit>> build() async {
    final result = await ref.watch(getSavingsHabitsProvider)(userId: userId);
    return result.fold(
      (failure) => throw Exception(failure.message),
      (habits) => habits,
    );
  }

  Future<void> refresh() async => ref.invalidateSelf();
}

final savingsHabitsProvider =
    AsyncNotifierProvider.family<
      SavingsHabitsNotifier,
      List<SavingsHabit>,
      String
    >((arg) => SavingsHabitsNotifier(arg));

class PortfolioTrendsNotifier extends AsyncNotifier<List<PortfolioTrend>> {
  final String userId;
  PortfolioTrendsNotifier(this.userId);

  @override
  Future<List<PortfolioTrend>> build() async {
    final now = DateTime.now();
    final result = await ref.watch(getPortfolioTrendsProvider)(
      userId: userId,
      startDate: DateTime(now.year - 1, now.month, 1),
      endDate: now,
    );
    return result.fold(
      (failure) => throw Exception(failure.message),
      (trends) => trends,
    );
  }

  Future<void> refresh({DateTime? startDate, DateTime? endDate}) async {
    ref.invalidateSelf();
  }
}

final portfolioTrendsProvider =
    AsyncNotifierProvider.family<
      PortfolioTrendsNotifier,
      List<PortfolioTrend>,
      String
    >((arg) => PortfolioTrendsNotifier(arg));

class FinancialInsightsNotifier extends AsyncNotifier<List<FinancialInsight>> {
  final String userId;
  FinancialInsightsNotifier(this.userId);

  @override
  Future<List<FinancialInsight>> build() async {
    final result = await ref.watch(getFinancialInsightsProvider)(
      userId: userId,
    );
    return result.fold(
      (failure) => throw Exception(failure.message),
      (insights) => insights,
    );
  }

  Future<void> refresh() async => ref.invalidateSelf();
}

final financialInsightsProvider =
    AsyncNotifierProvider.family<
      FinancialInsightsNotifier,
      List<FinancialInsight>,
      String
    >((arg) => FinancialInsightsNotifier(arg));

/// Arg class for TrendDataNotifier family
class TrendDataArg {
  final String userId;
  final String trendType;
  final String? category;
  final String? habitId;
  final int months;

  const TrendDataArg({
    required this.userId,
    required this.trendType,
    this.category,
    this.habitId,
    required this.months,
  });

  @override
  bool operator ==(Object other) =>
      other is TrendDataArg &&
      userId == other.userId &&
      trendType == other.trendType &&
      category == other.category &&
      habitId == other.habitId &&
      months == other.months;

  @override
  int get hashCode => Object.hash(userId, trendType, category, habitId, months);
}

class TrendDataNotifier extends AsyncNotifier<List<TrendDataPoint>> {
  final TrendDataArg arg;
  TrendDataNotifier(this.arg);

  @override
  Future<List<TrendDataPoint>> build() async {
    final getTrendData = ref.watch(getTrendDataProvider);
    late final result;

    if (arg.trendType == 'spending' && arg.category != null) {
      result = await getTrendData.getSpendingTrend(
        userId: arg.userId,
        category: arg.category!,
        months: arg.months,
      );
    } else if (arg.trendType == 'savings' && arg.habitId != null) {
      result = await getTrendData.getSavingsTrend(
        userId: arg.userId,
        habitId: arg.habitId!,
        months: arg.months,
      );
    } else if (arg.trendType == 'portfolio') {
      result = await getTrendData.getPortfolioValueTrend(
        userId: arg.userId,
        months: arg.months,
      );
    } else {
      return [];
    }

    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => data,
    );
  }

  Future<void> refresh() async => ref.invalidateSelf();
}

final trendDataProvider =
    AsyncNotifierProvider.family<
      TrendDataNotifier,
      List<TrendDataPoint>,
      TrendDataArg
    >((arg) => TrendDataNotifier(arg));
