import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/alert_settings.dart';

part 'alert_settings_model.freezed.dart';
part 'alert_settings_model.g.dart';

@freezed
abstract class AlertSettingsModel with _$AlertSettingsModel {
  const factory AlertSettingsModel({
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
    required String notificationFrequency,
    required bool quietHoursEnabled,
    String? quietHoursStart,
    String? quietHoursEnd,
    required bool dismissedAlertsAutoDelete,
    required int autoDeleteDays,
    required DateTime updatedAt,
  }) = _AlertSettingsModel;

  const AlertSettingsModel._();

  factory AlertSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$AlertSettingsModelFromJson(json);

  AlertSettings toDomainEntity() {
    return AlertSettings(
      userId: userId,
      enableNotifications: enableNotifications,
      enablePushNotifications: enablePushNotifications,
      enableEmailNotifications: enableEmailNotifications,
      enableSMSNotifications: enableSMSNotifications,
      enableOverspendingAlerts: enableOverspendingAlerts,
      enableLargeTransactionAlerts: enableLargeTransactionAlerts,
      enableBudgetAlerts: enableBudgetAlerts,
      enableCategoryAlerts: enableCategoryAlerts,
      enableRecurringAlerts: enableRecurringAlerts,
      soundEnabled: soundEnabled,
      vibrationEnabled: vibrationEnabled,
      notificationFrequency: notificationFrequency,
      quietHoursEnabled: quietHoursEnabled,
      quietHoursStart: quietHoursStart,
      quietHoursEnd: quietHoursEnd,
      dismissedAlertsAutoDelete: dismissedAlertsAutoDelete,
      autoDeleteDays: autoDeleteDays,
      updatedAt: updatedAt,
    );
  }

  static AlertSettingsModel fromDomainEntity(AlertSettings settings) {
    return AlertSettingsModel(
      userId: settings.userId,
      enableNotifications: settings.enableNotifications,
      enablePushNotifications: settings.enablePushNotifications,
      enableEmailNotifications: settings.enableEmailNotifications,
      enableSMSNotifications: settings.enableSMSNotifications,
      enableOverspendingAlerts: settings.enableOverspendingAlerts,
      enableLargeTransactionAlerts: settings.enableLargeTransactionAlerts,
      enableBudgetAlerts: settings.enableBudgetAlerts,
      enableCategoryAlerts: settings.enableCategoryAlerts,
      enableRecurringAlerts: settings.enableRecurringAlerts,
      soundEnabled: settings.soundEnabled,
      vibrationEnabled: settings.vibrationEnabled,
      notificationFrequency: settings.notificationFrequency,
      quietHoursEnabled: settings.quietHoursEnabled,
      quietHoursStart: settings.quietHoursStart,
      quietHoursEnd: settings.quietHoursEnd,
      dismissedAlertsAutoDelete: settings.dismissedAlertsAutoDelete,
      autoDeleteDays: settings.autoDeleteDays,
      updatedAt: settings.updatedAt,
    );
  }
}
