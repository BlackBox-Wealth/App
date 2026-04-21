import '../entities/alert.dart';

abstract class AlertRepository {
  // Remote Security Alerts (Backend API)
  Future<List<Alert>> getSecurityAlerts({bool? isRead});
  Future<void> markAsRead(String alertId);
  Future<int> getUnreadCount();

  // Local/General Alert Management
  Future<void> createAlert(Alert alert);
  Future<List<Alert>> getAllAlerts();
  Future<List<Alert>> getPendingAlerts();
  @Deprecated('Use markAsRead')
  Future<void> markAlertAsViewed(String alertId);
  Future<void> dismissAlert(String alertId);
  Future<void> deleteAlert(String alertId);
  
  // Query Alerts
  Future<List<Alert>> getAlertsByType(String type);
  Future<List<Alert>> getAlertsBySeverity(String severity);
  Future<List<Alert>> getRecentAlerts({int limit = 20});
  Future<int> getPendingAlertCount();
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld);
}
