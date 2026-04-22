import 'package:riverpod/riverpod.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_actions_local_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_actions_remote_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/repositories/wealth_actions_repository_impl.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_action.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/repositories/wealth_actions_repository.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/usecases/wealth_actions_usecases.dart';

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

final wealthActionsRepositoryProvider = Provider<WealthActionsRepository>((
  ref,
) {
  return WealthActionsRepositoryImpl(
    remoteDataSource: ref.watch(wealthActionsRemoteDataSourceProvider),
    localDataSource: ref.watch(wealthActionsLocalDataSourceProvider),
  );
});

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

/// AsyncNotifier for managing recommended actions
class RecommendedActionsNotifier extends AsyncNotifier<List<WealthAction>> {
  final String userId;
  late final GetRecommendedActions _getRecommendedActions;

  RecommendedActionsNotifier(this.userId);

  @override
  Future<List<WealthAction>> build() async {
    _getRecommendedActions = ref.watch(getRecommendedActionsProvider);
    final result = await _getRecommendedActions(userId: userId);
    return result.fold((failure) => throw failure, (actions) => actions);
  }

  Future<void> refresh() =>
      ref.refresh(recommendedActionsProvider(userId).future);
}

/// AsyncNotifier for managing top priority actions
class TopPriorityActionsNotifier extends AsyncNotifier<List<WealthAction>> {
  final String userId;
  final int limit;
  late final GetTopPriorityActions _getTopPriorityActions;

  TopPriorityActionsNotifier({required this.userId, required this.limit});

  @override
  Future<List<WealthAction>> build() async {
    _getTopPriorityActions = ref.watch(getTopPriorityActionsProvider);
    final result = await _getTopPriorityActions(userId: userId, limit: limit);
    return result.fold((failure) => throw failure, (actions) => actions);
  }

  Future<void> refresh() =>
      ref.refresh(topPriorityActionsProvider((userId, limit)).future);
}

/// AsyncNotifier for managing actions by category
class ActionsByCategoryNotifier extends AsyncNotifier<List<WealthAction>> {
  final String userId;
  final String category;
  late final GetActionsByCategory _getActionsByCategory;

  ActionsByCategoryNotifier({required this.userId, required this.category});

  @override
  Future<List<WealthAction>> build() async {
    _getActionsByCategory = ref.watch(getActionsByCategoryProvider);
    final result = await _getActionsByCategory(
      userId: userId,
      category: category,
    );
    return result.fold((failure) => throw failure, (actions) => actions);
  }

  Future<void> refresh() =>
      ref.refresh(actionsByCategoryProvider((userId, category)).future);
}

/// AsyncNotifier for managing completed actions
class CompletedActionsNotifier extends AsyncNotifier<List<WealthAction>> {
  final String userId;

  CompletedActionsNotifier(this.userId);

  @override
  Future<List<WealthAction>> build() async {
    final repository = ref.watch(wealthActionsRepositoryProvider);
    final result = await repository.getCompletedActions(userId: userId);
    return result.fold((failure) => throw failure, (actions) => actions);
  }

  Future<void> refresh() =>
      ref.refresh(completedActionsProvider(userId).future);
}

/// AsyncNotifier for action operations (update status, dismiss)
class ActionOperationNotifier extends AsyncNotifier<void> {
  final String userId;
  late final UpdateActionStatus _updateActionStatus;
  late final DismissAction _dismissAction;

  ActionOperationNotifier(this.userId);

  @override
  Future<void> build() async {
    _updateActionStatus = ref.watch(updateActionStatusProvider);
    _dismissAction = ref.watch(dismissActionProvider);
    return;
  }

  Future<void> updateStatus(String actionId, String newStatus) async {
    state = const AsyncValue.loading();
    final result = await _updateActionStatus(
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
    final result = await _dismissAction(userId: userId, actionId: actionId);
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (success) => const AsyncValue.data(null),
    );
  }
}

// ============== PROVIDERS ==============

/// Provider for recommended actions (family - parameterized by userId)
final recommendedActionsProvider =
    AsyncNotifierProvider.family<
      RecommendedActionsNotifier,
      List<WealthAction>,
      String
    >((userId) => RecommendedActionsNotifier(userId));

/// Provider for top priority actions (family - parameterized by userId and limit)
final topPriorityActionsProvider =
    AsyncNotifierProvider.family<
      TopPriorityActionsNotifier,
      List<WealthAction>,
      (String userId, int limit)
    >(
      (params) =>
          TopPriorityActionsNotifier(userId: params.$1, limit: params.$2),
    );

/// Provider for actions by category (family - parameterized by userId and category)
final actionsByCategoryProvider =
    AsyncNotifierProvider.family<
      ActionsByCategoryNotifier,
      List<WealthAction>,
      (String userId, String category)
    >(
      (params) =>
          ActionsByCategoryNotifier(userId: params.$1, category: params.$2),
    );

/// Provider for completed actions (family - parameterized by userId)
final completedActionsProvider =
    AsyncNotifierProvider.family<
      CompletedActionsNotifier,
      List<WealthAction>,
      String
    >((userId) => CompletedActionsNotifier(userId));

/// Provider for action operations
final actionOperationProvider =
    AsyncNotifierProvider.family<ActionOperationNotifier, void, String>(
      (userId) => ActionOperationNotifier(userId),
    );
