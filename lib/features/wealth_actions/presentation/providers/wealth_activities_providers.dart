import 'package:riverpod/riverpod.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/datasources/wealth_activities_local_datasource.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/datasources/wealth_activities_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/repositories/wealth_activities_repository_impl.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/repositories/wealth_activities_repository.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/usecases/wealth_activities_usecases.dart';

// ============== DATA SOURCES ==============

final wealthActivitiesRemoteDataSourceProvider =
    Provider<WealthActivitiesRemoteDataSource>(
  (ref) => WealthActivitiesRemoteDataSourceImpl(),
);

final wealthActivitiesLocalDataSourceProvider =
    Provider<WealthActivitiesLocalDataSource>(
  (ref) => WealthActivitiesLocalDataSourceImpl(),
);

// ============== REPOSITORY ==============

final wealthActivitiesRepositoryProvider = Provider<WealthActivitiesRepository>(
  (ref) {
    return WealthActivitiesRepositoryImpl(
      remoteDataSource: ref.watch(wealthActivitiesRemoteDataSourceProvider),
      localDataSource: ref.watch(wealthActivitiesLocalDataSourceProvider),
    );
  },
);

// ============== USE CASES ==============

final getActivitiesProvider = Provider<GetActivities>(
  (ref) => GetActivities(ref.watch(wealthActivitiesRepositoryProvider)),
);

final getActivitiesByTypeProvider = Provider<GetActivitiesByType>(
  (ref) => GetActivitiesByType(ref.watch(wealthActivitiesRepositoryProvider)),
);

final getInProgressActivitiesProvider = Provider<GetInProgressActivities>(
  (ref) =>
      GetInProgressActivities(ref.watch(wealthActivitiesRepositoryProvider)),
);

final createActivityProvider = Provider<CreateActivity>(
  (ref) => CreateActivity(ref.watch(wealthActivitiesRepositoryProvider)),
);

final updateActivityStepProvider = Provider<UpdateActivityStep>(
  (ref) => UpdateActivityStep(ref.watch(wealthActivitiesRepositoryProvider)),
);

final completeActivityProvider = Provider<CompleteActivity>(
  (ref) => CompleteActivity(ref.watch(wealthActivitiesRepositoryProvider)),
);

final abandonActivityProvider = Provider<AbandonActivity>(
  (ref) => AbandonActivity(ref.watch(wealthActivitiesRepositoryProvider)),
);

final getActivityProgressProvider = Provider<GetActivityProgress>(
  (ref) => GetActivityProgress(ref.watch(wealthActivitiesRepositoryProvider)),
);

final getRecommendedActivitiesProvider = Provider<GetRecommendedActivities>(
  (ref) =>
      GetRecommendedActivities(ref.watch(wealthActivitiesRepositoryProvider)),
);

// ============== STATE NOTIFIERS ==============

/// StateNotifier for all user activities
class AllActivitiesNotifier
    extends StateNotifier<AsyncValue<List<WealthActivity>>> {
  final GetActivities getActivities;
  final String userId;

  AllActivitiesNotifier({
    required this.getActivities,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadActivities();
  }

  Future<void> loadActivities() async {
    state = const AsyncValue.loading();
    final result = await getActivities(userId: userId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activities) => AsyncValue.data(activities),
    );
  }

  Future<void> refresh() => loadActivities();
}

/// StateNotifier for activities by type
class ActivitiesByTypeNotifier
    extends StateNotifier<AsyncValue<List<WealthActivity>>> {
  final GetActivitiesByType getActivitiesByType;
  final String userId;
  final String type;

  ActivitiesByTypeNotifier({
    required this.getActivitiesByType,
    required this.userId,
    required this.type,
  }) : super(const AsyncValue.loading()) {
    loadActivities();
  }

  Future<void> loadActivities() async {
    state = const AsyncValue.loading();
    final result = await getActivitiesByType(userId: userId, type: type);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activities) => AsyncValue.data(activities),
    );
  }

  Future<void> refresh() => loadActivities();
}

/// StateNotifier for in-progress activities
class InProgressActivitiesNotifier
    extends StateNotifier<AsyncValue<List<WealthActivity>>> {
  final GetInProgressActivities getInProgressActivities;
  final String userId;

  InProgressActivitiesNotifier({
    required this.getInProgressActivities,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadActivities();
  }

  Future<void> loadActivities() async {
    state = const AsyncValue.loading();
    final result = await getInProgressActivities(userId: userId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activities) => AsyncValue.data(activities),
    );
  }

  Future<void> refresh() => loadActivities();
}

/// StateNotifier for recommended activities
class RecommendedActivitiesNotifier
    extends StateNotifier<AsyncValue<List<WealthActivity>>> {
  final GetRecommendedActivities getRecommendedActivities;
  final String userId;

  RecommendedActivitiesNotifier({
    required this.getRecommendedActivities,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadActivities();
  }

  Future<void> loadActivities() async {
    state = const AsyncValue.loading();
    final result = await getRecommendedActivities(userId: userId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activities) => AsyncValue.data(activities),
    );
  }

  Future<void> refresh() => loadActivities();
}

/// StateNotifier for activity operations (update, complete, abandon)
class ActivityOperationNotifier
    extends StateNotifier<AsyncValue<WealthActivity?>> {
  final UpdateActivityStep updateActivityStep;
  final CompleteActivity completeActivity;
  final AbandonActivity abandonActivity;

  ActivityOperationNotifier({
    required this.updateActivityStep,
    required this.completeActivity,
    required this.abandonActivity,
  }) : super(const AsyncValue.data(null));

  Future<void> updateStep({
    required String activityId,
    required int stepIndex,
    required Map<String, dynamic> stepData,
  }) async {
    state = const AsyncValue.loading();
    final result = await updateActivityStep(
      activityId: activityId,
      stepIndex: stepIndex,
      stepData: stepData,
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activity) => AsyncValue.data(activity),
    );
  }

  Future<void> complete({required String activityId}) async {
    state = const AsyncValue.loading();
    final result = await completeActivity(activityId: activityId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activity) => AsyncValue.data(activity),
    );
  }

  Future<void> abandon({required String activityId}) async {
    state = const AsyncValue.loading();
    final result = await abandonActivity(activityId: activityId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activity) => AsyncValue.data(activity),
    );
  }

  void reset() {
    state = const AsyncValue.data(null);
  }
}

// ============== FAMILY PROVIDERS ==============

/// Provider for all activities (family by userId)
final allActivitiesProvider = StateNotifierProvider.family<
    AllActivitiesNotifier, AsyncValue<List<WealthActivity>>, String>(
  (ref, userId) {
    return AllActivitiesNotifier(
      getActivities: ref.watch(getActivitiesProvider),
      userId: userId,
    );
  },
);

/// Provider for activities by type (family by userId and type)
final activitiesByTypeProvider = StateNotifierProvider.family<
    ActivitiesByTypeNotifier,
    AsyncValue<List<WealthActivity>>,
    (String userId, String type)>(
  (ref, params) {
    return ActivitiesByTypeNotifier(
      getActivitiesByType: ref.watch(getActivitiesByTypeProvider),
      userId: params.$1,
      type: params.$2,
    );
  },
);

/// Provider for in-progress activities (family by userId)
final inProgressActivitiesProvider = StateNotifierProvider.family<
    InProgressActivitiesNotifier, AsyncValue<List<WealthActivity>>, String>(
  (ref, userId) {
    return InProgressActivitiesNotifier(
      getInProgressActivities: ref.watch(getInProgressActivitiesProvider),
      userId: userId,
    );
  },
);

/// Provider for recommended activities (family by userId)
final recommendedActivitiesProvider = StateNotifierProvider.family<
    RecommendedActivitiesNotifier, AsyncValue<List<WealthActivity>>, String>(
  (ref, userId) {
    return RecommendedActivitiesNotifier(
      getRecommendedActivities: ref.watch(getRecommendedActivitiesProvider),
      userId: userId,
    );
  },
);

/// Provider for activity operations (family by userId)
final activityOperationProvider = StateNotifierProvider.family<
    ActivityOperationNotifier, AsyncValue<WealthActivity?>, String>(
  (ref, userId) {
    return ActivityOperationNotifier(
      updateActivityStep: ref.watch(updateActivityStepProvider),
      completeActivity: ref.watch(completeActivityProvider),
      abandonActivity: ref.watch(abandonActivityProvider),
    );
  },
);
