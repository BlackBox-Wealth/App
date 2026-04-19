import '../entities/alert.dart';

abstract class AlertRepository {
  // Alert Management
  Future<void> createAlert(Alert alert);
  Future<List<Alert>> getAllAlerts(String userId);
  Future<List<Alert>> getPendingAlerts(String userId);
  Future<void> markAlertAsViewed(String alertId);
  Future<void> dismissAlert(String alertId);
  Future<void> deleteAlert(String alertId);
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld);

  // Query Alerts
  Future<List<Alert>> getAlertsByType(String userId, String type);
  Future<List<Alert>> getAlertsBySeverity(String userId, String severity);
  Future<List<Alert>> getRecentAlerts(String userId, {int limit = 20});
  Future<int> getPendingAlertCount(String userId);
}
