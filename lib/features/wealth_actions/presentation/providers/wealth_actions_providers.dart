import 'package:riverpod/riverpod.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/datasources/wealth_actions_local_datasource.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/datasources/wealth_actions_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/data/repositories/wealth_actions_repository_impl.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/repositories/wealth_actions_repository.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/usecases/wealth_actions_usecases.dart';

// ============== DATA SOURCES ==============

final wealthActionsRemoteDataSourceProvider =
    Provider<WealthActionsRemoteDataSource>(
  (ref) => WealthActionsRemoteDataSourceImpl(),
);

final wealthActionsLocalDataSourceProvider =
    Provider<WealthActionsLocalDataSource>(
  (ref) => WealthActionsLocalDataSourceImpl(),
);

// ============== REPOSITORY ==============

final wealthActionsRepositoryProvider = Provider<WealthActionsRepository>(
  (ref) {
    return WealthActionsRepositoryImpl(
      remoteDataSource: ref.watch(wealthActionsRemoteDataSourceProvider),
      localDataSource: ref.watch(wealthActionsLocalDataSourceProvider),
    );
  },
);

// ============== USE CASES ==============

final getRecommendedActionsProvider = Provider<GetRecommendedActions>(
  (ref) => GetRecommendedActions(ref.watch(wealthActionsRepositoryProvider)),
);

final getActionsByCategoryProvider = Provider<GetActionsByCategory>(
  (ref) => GetActionsByCategory(ref.watch(wealthActionsRepositoryProvider)),
);

final getTopPriorityActionsProvider = Provider<GetTopPriorityActions>(
  (ref) => GetTopPriorityActions(ref.watch(wealthActionsRepositoryProvider)),
);

final updateActionStatusProvider = Provider<UpdateActionStatus>(
  (ref) => UpdateActionStatus(ref.watch(wealthActionsRepositoryProvider)),
);

final dismissActionProvider = Provider<DismissAction>(
  (ref) => DismissAction(ref.watch(wealthActionsRepositoryProvider)),
);

final generateRecommendationsProvider = Provider<GenerateRecommendations>(
  (ref) => GenerateRecommendations(ref.watch(wealthActionsRepositoryProvider)),
);

// ============== STATE NOTIFIERS ==============

/// StateNotifier for managing recommended actions
class RecommendedActionsNotifier
    extends StateNotifier<AsyncValue<List<WealthAction>>> {
  final GetRecommendedActions getRecommendedActions;
  final String userId;

  RecommendedActionsNotifier({
    required this.getRecommendedActions,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadActions();
  }

  Future<void> loadActions() async {
    state = const AsyncValue.loading();
    final result = await getRecommendedActions(userId: userId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (actions) => AsyncValue.data(actions),
    );
  }

  Future<void> refresh() => loadActions();
}

/// StateNotifier for managing top priority actions
class TopPriorityActionsNotifier
    extends StateNotifier<AsyncValue<List<WealthAction>>> {
  final GetTopPriorityActions getTopPriorityActions;
  final String userId;
  final int limit;

  TopPriorityActionsNotifier({
    required this.getTopPriorityActions,
    required this.userId,
    required this.limit,
  }) : super(const AsyncValue.loading()) {
    loadActions();
  }

  Future<void> loadActions() async {
    state = const AsyncValue.loading();
    final result = await getTopPriorityActions(
      userId: userId,
      limit: limit,
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (actions) => AsyncValue.data(actions),
    );
  }

  Future<void> refresh() => loadActions();
}

/// StateNotifier for managing actions by category
class ActionsByCategoryNotifier
    extends StateNotifier<AsyncValue<List<WealthAction>>> {
  final GetActionsByCategory getActionsByCategory;
  final String userId;
  final String category;

  ActionsByCategoryNotifier({
    required this.getActionsByCategory,
    required this.userId,
    required this.category,
  }) : super(const AsyncValue.loading()) {
    loadActions();
  }

  Future<void> loadActions() async {
    state = const AsyncValue.loading();
    final result = await getActionsByCategory(
      userId: userId,
      category: category,
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (actions) => AsyncValue.data(actions),
    );
  }

  Future<void> refresh() => loadActions();
}

/// StateNotifier for managing completed actions
class CompletedActionsNotifier
    extends StateNotifier<AsyncValue<List<WealthAction>>> {
  final WealthActionsRepository repository;
  final String userId;

  CompletedActionsNotifier({
    required this.repository,
    required this.userId,
  }) : super(const AsyncValue.loading()) {
    loadActions();
  }

  Future<void> loadActions() async {
    state = const AsyncValue.loading();
    final result = await repository.getCompletedActions(userId: userId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (actions) => AsyncValue.data(actions),
    );
  }

  Future<void> refresh() => loadActions();
}

/// StateNotifier for action operations (update status, dismiss)
class ActionOperationNotifier extends StateNotifier<AsyncValue<void>> {
  final UpdateActionStatus updateActionStatus;
  final DismissAction dismissAction;
  final String userId;

  ActionOperationNotifier({
    required this.updateActionStatus,
    required this.dismissAction,
    required this.userId,
  }) : super(const AsyncValue.data(null));

  Future<void> updateStatus(String actionId, String newStatus) async {
    state = const AsyncValue.loading();
    final result = await updateActionStatus(
      userId: userId,
      actionId: actionId,
      newStatus: newStatus,
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (success) => const AsyncValue.data(null),
    );
  }

  Future<void> dismiss(String actionId) async {
    state = const AsyncValue.loading();
    final result = await dismissAction(userId: userId, actionId: actionId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (success) => const AsyncValue.data(null),
    );
  }
}

// ============== PROVIDERS ==============

/// Provider for recommended actions (family - parameterized by userId)
final recommendedActionsProvider = StateNotifierProvider.family<
    RecommendedActionsNotifier, AsyncValue<List<WealthAction>>, String>(
  (ref, userId) => RecommendedActionsNotifier(
    getRecommendedActions: ref.watch(getRecommendedActionsProvider),
    userId: userId,
  ),
);

/// Provider for top priority actions (family - parameterized by userId and limit)
final topPriorityActionsProvider = StateNotifierProvider.family<
    TopPriorityActionsNotifier,
    AsyncValue<List<WealthAction>>,
    (String userId, int limit)>(
  (ref, params) => TopPriorityActionsNotifier(
    getTopPriorityActions: ref.watch(getTopPriorityActionsProvider),
    userId: params.$1,
    limit: params.$2,
  ),
);

/// Provider for actions by category (family - parameterized by userId and category)
final actionsByCategoryProvider = StateNotifierProvider.family<
    ActionsByCategoryNotifier,
    AsyncValue<List<WealthAction>>,
    (String userId, String category)>(
  (ref, params) => ActionsByCategoryNotifier(
    getActionsByCategory: ref.watch(getActionsByCategoryProvider),
    userId: params.$1,
    category: params.$2,
  ),
);

/// Provider for completed actions (family - parameterized by userId)
final completedActionsProvider = StateNotifierProvider.family<
    CompletedActionsNotifier, AsyncValue<List<WealthAction>>, String>(
  (ref, userId) => CompletedActionsNotifier(
    repository: ref.watch(wealthActionsRepositoryProvider),
    userId: userId,
  ),
);

/// Provider for action operations
final actionOperationProvider = StateNotifierProvider.family<
    ActionOperationNotifier, AsyncValue<void>, String>(
  (ref, userId) => ActionOperationNotifier(
    updateActionStatus: ref.watch(updateActionStatusProvider),
    dismissAction: ref.watch(dismissActionProvider),
    userId: userId,
  ),
);
