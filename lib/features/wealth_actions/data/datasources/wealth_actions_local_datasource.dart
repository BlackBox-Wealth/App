import 'package:secure_wealth_guardian/features/wealth_actions/data/models/wealth_action_model.dart';

/// Abstract interface for wealth actions local data source
abstract class WealthActionsLocalDataSource {
  /// Save recommendations to cache
  Future<void> cacheRecommendations(
    String userId,
    List<WealthActionModel> actions,
  );

  /// Get cached recommendations
  Future<List<WealthActionModel>?> getCachedRecommendations(String userId);

  /// Clear cache for user
  Future<void> clearCache(String userId);

  /// Update action in cache
  Future<void> updateActionInCache(
    String userId,
    WealthActionModel action,
  );

  /// Remove action from cache
  Future<void> removeActionFromCache(String userId, String actionId);
}

/// In-memory implementation of wealth actions local data source
class WealthActionsLocalDataSourceImpl implements WealthActionsLocalDataSource {
  // Simple in-memory cache: userId -> List<WealthActionModel>
  final Map<String, List<WealthActionModel>> _cache = {};

  @override
  Future<void> cacheRecommendations(
    String userId,
    List<WealthActionModel> actions,
  ) async {
    _cache[userId] = actions;
  }

  @override
  Future<List<WealthActionModel>?> getCachedRecommendations(
    String userId,
  ) async {
    return _cache[userId];
  }

  @override
  Future<void> clearCache(String userId) async {
    _cache.remove(userId);
  }

  @override
  Future<void> updateActionInCache(
    String userId,
    WealthActionModel action,
  ) async {
    if (!_cache.containsKey(userId)) {
      _cache[userId] = [];
    }

    final userActions = _cache[userId]!;
    final index = userActions.indexWhere((a) => a.id == action.id);

    if (index != -1) {
      userActions[index] = action;
    } else {
      userActions.add(action);
    }
  }

  @override
  Future<void> removeActionFromCache(
    String userId,
    String actionId,
  ) async {
    if (_cache.containsKey(userId)) {
      _cache[userId]!.removeWhere((a) => a.id == actionId);
    }
  }
}
