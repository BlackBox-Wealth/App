import 'package:riverpod/riverpod.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_activities_local_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_activities_remote_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/repositories/wealth_activities_repository_impl.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/repositories/wealth_activities_repository.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/usecases/wealth_activities_usecases.dart';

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

/// AsyncNotifier for all user activities
class AllActivitiesNotifier extends AsyncNotifier<List<WealthActivity>> {
  final String userId;
  late final GetActivities _getActivities;

  AllActivitiesNotifier(this.userId);

  @override
  Future<List<WealthActivity>> build() async {
    _getActivities = ref.watch(getActivitiesProvider);
    final result = await _getActivities(userId: userId);
    return result.fold((failure) => throw failure, (activities) => activities);
  }

  Future<void> refresh() => ref.refresh(allActivitiesProvider(userId).future);
}

/// AsyncNotifier for activities by type
class ActivitiesByTypeNotifier extends AsyncNotifier<List<WealthActivity>> {
  final String userId;
  final String type;
  late final GetActivitiesByType _getActivitiesByType;

  ActivitiesByTypeNotifier({required this.userId, required this.type});

  @override
  Future<List<WealthActivity>> build() async {
    _getActivitiesByType = ref.watch(getActivitiesByTypeProvider);
    final result = await _getActivitiesByType(userId: userId, type: type);
    return result.fold((failure) => throw failure, (activities) => activities);
  }

  Future<void> refresh() =>
      ref.refresh(activitiesByTypeProvider((userId, type)).future);
}

/// AsyncNotifier for in-progress activities
class InProgressActivitiesNotifier extends AsyncNotifier<List<WealthActivity>> {
  final String userId;
  late final GetInProgressActivities _getInProgressActivities;

  InProgressActivitiesNotifier(this.userId);

  @override
  Future<List<WealthActivity>> build() async {
    _getInProgressActivities = ref.watch(getInProgressActivitiesProvider);
    final result = await _getInProgressActivities(userId: userId);
    return result.fold((failure) => throw failure, (activities) => activities);
  }

  Future<void> refresh() =>
      ref.refresh(inProgressActivitiesProvider(userId).future);
}

/// AsyncNotifier for recommended activities
class RecommendedActivitiesNotifier
    extends AsyncNotifier<List<WealthActivity>> {
  final String userId;
  late final GetRecommendedActivities _getRecommendedActivities;

  RecommendedActivitiesNotifier(this.userId);

  @override
  Future<List<WealthActivity>> build() async {
    _getRecommendedActivities = ref.watch(getRecommendedActivitiesProvider);
    final result = await _getRecommendedActivities(userId: userId);
    return result.fold((failure) => throw failure, (activities) => activities);
  }

  Future<void> refresh() =>
      ref.refresh(recommendedActivitiesProvider(userId).future);
}

/// AsyncNotifier for activity operations (update, complete, abandon)
class ActivityOperationNotifier extends AsyncNotifier<WealthActivity?> {
  final String userId;
  late final UpdateActivityStep _updateActivityStep;
  late final CompleteActivity _completeActivity;
  late final AbandonActivity _abandonActivity;

  ActivityOperationNotifier(this.userId);

  @override
  Future<WealthActivity?> build() async {
    _updateActivityStep = ref.watch(updateActivityStepProvider);
    _completeActivity = ref.watch(completeActivityProvider);
    _abandonActivity = ref.watch(abandonActivityProvider);
    return null;
  }

  Future<void> updateStep({
    required String activityId,
    required int stepIndex,
    required Map<String, dynamic> stepData,
  }) async {
    state = const AsyncValue.loading();
    final result = await _updateActivityStep(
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
    final result = await _completeActivity(activityId: activityId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (activity) => AsyncValue.data(activity),
    );
  }

  Future<void> abandon({required String activityId}) async {
    state = const AsyncValue.loading();
    final result = await _abandonActivity(activityId: activityId);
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
final allActivitiesProvider =
    AsyncNotifierProvider.family<
      AllActivitiesNotifier,
      List<WealthActivity>,
      String
    >((userId) => AllActivitiesNotifier(userId));

/// Provider for activities by type (family by userId and type)
final activitiesByTypeProvider =
    AsyncNotifierProvider.family<
      ActivitiesByTypeNotifier,
      List<WealthActivity>,
      (String userId, String type)
    >((params) => ActivitiesByTypeNotifier(userId: params.$1, type: params.$2));

/// Provider for in-progress activities (family by userId)
final inProgressActivitiesProvider =
    AsyncNotifierProvider.family<
      InProgressActivitiesNotifier,
      List<WealthActivity>,
      String
    >((userId) => InProgressActivitiesNotifier(userId));

/// Provider for recommended activities (family by userId)
final recommendedActivitiesProvider =
    AsyncNotifierProvider.family<
      RecommendedActivitiesNotifier,
      List<WealthActivity>,
      String
    >((userId) => RecommendedActivitiesNotifier(userId));

/// Provider for activity operations (family by userId)
final activityOperationProvider =
    AsyncNotifierProvider.family<
      ActivityOperationNotifier,
      WealthActivity?,
      String
    >((userId) => ActivityOperationNotifier(userId));
