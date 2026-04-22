// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertSettingsModel _$AlertSettingsModelFromJson(Map<String, dynamic> json) =>
    _AlertSettingsModel(
      userId: json['userId'] as String,
      enableNotifications: json['enableNotifications'] as bool,
      enablePushNotifications: json['enablePushNotifications'] as bool,
      enableEmailNotifications: json['enableEmailNotifications'] as bool,
      enableSMSNotifications: json['enableSMSNotifications'] as bool,
      enableOverspendingAlerts: json['enableOverspendingAlerts'] as bool,
      enableLargeTransactionAlerts:
          json['enableLargeTransactionAlerts'] as bool,
      enableBudgetAlerts: json['enableBudgetAlerts'] as bool,
      enableCategoryAlerts: json['enableCategoryAlerts'] as bool,
      enableRecurringAlerts: json['enableRecurringAlerts'] as bool,
      soundEnabled: json['soundEnabled'] as bool,
      vibrationEnabled: json['vibrationEnabled'] as bool,
      notificationFrequency: json['notificationFrequency'] as String,
      quietHoursEnabled: json['quietHoursEnabled'] as bool,
      quietHoursStart: json['quietHoursStart'] as String?,
      quietHoursEnd: json['quietHoursEnd'] as String?,
      dismissedAlertsAutoDelete: json['dismissedAlertsAutoDelete'] as bool,
      autoDeleteDays: (json['autoDeleteDays'] as num).toInt(),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$AlertSettingsModelToJson(_AlertSettingsModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'enableNotifications': instance.enableNotifications,
      'enablePushNotifications': instance.enablePushNotifications,
      'enableEmailNotifications': instance.enableEmailNotifications,
      'enableSMSNotifications': instance.enableSMSNotifications,
      'enableOverspendingAlerts': instance.enableOverspendingAlerts,
      'enableLargeTransactionAlerts': instance.enableLargeTransactionAlerts,
      'enableBudgetAlerts': instance.enableBudgetAlerts,
      'enableCategoryAlerts': instance.enableCategoryAlerts,
      'enableRecurringAlerts': instance.enableRecurringAlerts,
      'soundEnabled': instance.soundEnabled,
      'vibrationEnabled': instance.vibrationEnabled,
      'notificationFrequency': instance.notificationFrequency,
      'quietHoursEnabled': instance.quietHoursEnabled,
      'quietHoursStart': instance.quietHoursStart,
      'quietHoursEnd': instance.quietHoursEnd,
      'dismissedAlertsAutoDelete': instance.dismissedAlertsAutoDelete,
      'autoDeleteDays': instance.autoDeleteDays,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
