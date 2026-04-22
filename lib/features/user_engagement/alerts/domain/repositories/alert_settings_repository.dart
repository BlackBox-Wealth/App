import '../entities/alert_settings.dart';

abstract class AlertSettingsRepository {
  // Settings Management
  Future<AlertSettings> getSettings(String userId);
  Future<void> updateSettings(AlertSettings settings);
  Future<void> resetSettingsToDefault(String userId);

  // Notification Preferences
  Future<void> setNotificationEnabled(String userId, bool enabled);
  Future<void> setPushNotificationsEnabled(String userId, bool enabled);
  Future<void> setEmailNotificationsEnabled(String userId, bool enabled);
  Future<void> setSMSNotificationsEnabled(String userId, bool enabled);
  Future<void> setNotificationFrequency(String userId, String frequency);

  // Alert Type Preferences
  Future<void> setOverspendingAlertsEnabled(String userId, bool enabled);
  Future<void> setLargeTransactionAlertsEnabled(String userId, bool enabled);
  Future<void> setBudgetAlertsEnabled(String userId, bool enabled);
  Future<void> setCategoryAlertsEnabled(String userId, bool enabled);

  // Quiet Hours
  Future<void> setQuietHours(String userId, String startTime, String endTime);
  Future<void> setQuietHoursEnabled(String userId, bool enabled);
}
