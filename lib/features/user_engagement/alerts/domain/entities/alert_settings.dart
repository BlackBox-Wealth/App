import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_settings.freezed.dart';

@freezed
abstract class AlertSettings with _$AlertSettings {
  const factory AlertSettings({
    required String userId,
    required bool enableNotifications,
    required bool enablePushNotifications,
    required bool enableEmailNotifications,
    required bool enableSMSNotifications,
    required bool enableOverspendingAlerts,
    required bool enableLargeTransactionAlerts,
    required bool enableBudgetAlerts,
    required bool enableCategoryAlerts,
    required bool enableRecurringAlerts,
    required bool soundEnabled,
    required bool vibrationEnabled,
    required String notificationFrequency, // 'instant', 'hourly', 'daily'
    required bool quietHoursEnabled,
    String? quietHoursStart, // HH:mm format
    String? quietHoursEnd, // HH:mm format
    required bool dismissedAlertsAutoDelete,
    required int autoDeleteDays, // Days before auto-deleting dismissed alerts
    required DateTime updatedAt,
  }) = _AlertSettings;

  const AlertSettings._();

  bool get isQuietHoursActive {
    if (!quietHoursEnabled) return false;
    if (quietHoursStart == null || quietHoursEnd == null) return false;

    final now = DateTime.now();
    final startTime = _parseTime(quietHoursStart!);
    final endTime = _parseTime(quietHoursEnd!);

    if (startTime.isBefore(endTime)) {
      return now.hour >= startTime.hour && now.hour < endTime.hour;
    } else {
      return now.hour >= startTime.hour || now.hour < endTime.hour;
    }
  }

  static DateTime _parseTime(String time) {
    final parts = time.split(':');
    return DateTime(2024, 1, 1, int.parse(parts[0]), int.parse(parts[1]));
  }

  String get frequencyLabel {
    switch (notificationFrequency) {
      case 'instant':
        return 'Instant';
      case 'hourly':
        return 'Hourly';
      case 'daily':
        return 'Daily';
      default:
        return notificationFrequency;
    }
  }

  static AlertSettings defaultSettings(String userId) {
    return AlertSettings(
      userId: userId,
      enableNotifications: true,
      enablePushNotifications: true,
      enableEmailNotifications: false,
      enableSMSNotifications: false,
      enableOverspendingAlerts: true,
      enableLargeTransactionAlerts: true,
      enableBudgetAlerts: true,
      enableCategoryAlerts: true,
      enableRecurringAlerts: true,
      soundEnabled: true,
      vibrationEnabled: true,
      notificationFrequency: 'instant',
      quietHoursEnabled: false,
      quietHoursStart: '22:00',
      quietHoursEnd: '08:00',
      dismissedAlertsAutoDelete: true,
      autoDeleteDays: 30,
      updatedAt: DateTime.now(),
    );
  }
}
