import 'package:WealthVault/features/wealth_management/wealth_actions/data/models/wealth_activity_model.dart';

abstract class WealthActivitiesLocalDataSource {
  Future<void> cacheActivities(List<WealthActivityModel> activities);
  Future<List<WealthActivityModel>> getCachedActivities(String userId);
  Future<void> cacheActivity(WealthActivityModel activity);
  Future<WealthActivityModel?> getCachedActivity(String activityId);
  Future<void> removeActivity(String activityId);
  Future<void> clearAll();
}

class WealthActivitiesLocalDataSourceImpl
    implements WealthActivitiesLocalDataSource {
  final Map<String, List<WealthActivityModel>> _activitiesByUser = {};
  final Map<String, WealthActivityModel> _activitiesById = {};

  @override
  Future<void> cacheActivities(List<WealthActivityModel> activities) async {
    if (activities.isEmpty) return;

    final userId = activities.first.userId;
    _activitiesByUser[userId] = activities;

    for (final activity in activities) {
      _activitiesById[activity.id] = activity;
    }
  }

  @override
  Future<List<WealthActivityModel>> getCachedActivities(String userId) async {
    return _activitiesByUser[userId] ?? [];
  }

  @override
  Future<void> cacheActivity(WealthActivityModel activity) async {
    _activitiesById[activity.id] = activity;

    _activitiesByUser.putIfAbsent(activity.userId, () => []);
    final activities = _activitiesByUser[activity.userId]!;

    // Update or add activity
    final index = activities.indexWhere((a) => a.id == activity.id);
    if (index >= 0) {
      activities[index] = activity;
    } else {
      activities.add(activity);
    }
  }

  @override
  Future<WealthActivityModel?> getCachedActivity(String activityId) async {
    return _activitiesById[activityId];
  }

  @override
  Future<void> removeActivity(String activityId) async {
    final activity = _activitiesById[activityId];
    if (activity != null) {
      _activitiesByUser[activity.userId]?.removeWhere(
        (a) => a.id == activityId,
      );
    }
    _activitiesById.remove(activityId);
  }

  @override
  Future<void> clearAll() async {
    _activitiesByUser.clear();
    _activitiesById.clear();
  }
}
