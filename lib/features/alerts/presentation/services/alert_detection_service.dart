import '../../domain/entities/alert.dart';
import '../../domain/entities/alert_threshold.dart';
import '../../domain/entities/alert_settings.dart';
import '../../domain/repositories/alert_repository.dart';
import '../../domain/repositories/alert_threshold_repository.dart';
import '../../domain/repositories/alert_settings_repository.dart';

/// Service to detect and create alerts based on transactions
class AlertDetectionService {
  final AlertRepository alertRepository;
  final AlertThresholdRepository thresholdRepository;
  final AlertSettingsRepository settingsRepository;

  AlertDetectionService({
    required this.alertRepository,
    required this.thresholdRepository,
    required this.settingsRepository,
  });

  /// Check if an alert should be created for a large transaction
  Future<void> checkLargeTransactionAlert({
    required String userId,
    required double transactionAmount,
    required String category,
    required String merchantName,
    required String accountId,
    required String transactionId,
  }) async {
    final settings = await settingsRepository.getSettings(userId);

    // Skip if large transaction alerts are disabled
    if (!settings.enableLargeTransactionAlerts) {
      return;
    }

    // Skip if in quiet hours
    if (settings.isQuietHoursActive &&
        settings.notificationFrequency == 'instant') {
      return;
    }

    // Get per-transaction threshold
    final perTransactionLimit =
        await thresholdRepository.getPerTransactionLimitThreshold(userId);

    if (perTransactionLimit == null) {
      return;
    }

    // Check if transaction exceeds limit
    if (transactionAmount > perTransactionLimit.threshold) {
      final severity = _calculateSeverity(
        transactionAmount,
        perTransactionLimit.threshold,
        isPercentage: false,
      );

      final alert = Alert(
        id: 'alert_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        type: AlertType.largeTransaction,
        severity: severity,
        status: AlertStatus.pending,
        title: 'Large Transaction Detected',
        description:
            'You made a transaction of ${perTransactionLimit.currency} $transactionAmount at $merchantName. This is higher than your per-transaction limit of ${perTransactionLimit.threshold}.',
        amount: transactionAmount,
        category: category,
        merchantName: merchantName,
        accountId: accountId,
        transactionId: transactionId,
        createdAt: DateTime.now(),
      );

      await alertRepository.createAlert(alert);
    }
  }

  /// Check if an alert should be created for daily overspending
  Future<void> checkDailyOverspendingAlert({
    required String userId,
    required double dailySpending,
  }) async {
    final settings = await settingsRepository.getSettings(userId);

    if (!settings.enableOverspendingAlerts) {
      return;
    }

    if (settings.isQuietHoursActive &&
        settings.notificationFrequency == 'instant') {
      return;
    }

    final dailyLimit = await thresholdRepository.getDailyLimitThreshold(userId);

    if (dailyLimit == null) {
      return;
    }

    if (dailySpending > dailyLimit.threshold) {
      final overspentAmount = dailySpending - dailyLimit.threshold;
      final percentageOver =
          ((overspentAmount / dailyLimit.threshold) * 100).toStringAsFixed(1);

      final alert = Alert(
        id: 'alert_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        type: AlertType.overspending,
        severity: AlertSeverity.critical,
        status: AlertStatus.pending,
        title: 'Daily Spending Limit Exceeded',
        description:
            'You have exceeded your daily spending limit of ${dailyLimit.currency} ${dailyLimit.threshold}. Current spend: ${dailyLimit.currency} $dailySpending (${percentageOver}% over)',
        amount: dailySpending,
        createdAt: DateTime.now(),
      );

      await alertRepository.createAlert(alert);
    }
  }

  /// Check if an alert should be created for weekly overspending
  Future<void> checkWeeklyOverspendingAlert({
    required String userId,
    required double weeklySpending,
  }) async {
    final settings = await settingsRepository.getSettings(userId);

    if (!settings.enableBudgetAlerts) {
      return;
    }

    if (settings.isQuietHoursActive &&
        settings.notificationFrequency == 'instant') {
      return;
    }

    final weeklyLimit =
        await thresholdRepository.getThresholdsByType(userId, 'weekly');

    if (weeklyLimit.isEmpty) {
      return;
    }

    final mainLimit = weeklyLimit.firstWhere(
      (t) => t.category == null,
      orElse: () => weeklyLimit.first,
    );

    if (weeklySpending > mainLimit.threshold) {
      final percentageOver =
          ((weeklySpending - mainLimit.threshold) / mainLimit.threshold * 100)
              .toStringAsFixed(1);

      final alert = Alert(
        id: 'alert_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        type: AlertType.budgetExceeded,
        severity: AlertSeverity.high,
        status: AlertStatus.pending,
        title: 'Weekly Budget Alert',
        description:
            'Your weekly spending budget has exceeded by ${percentageOver}%. You have spent ${mainLimit.currency} $weeklySpending out of ${mainLimit.currency} ${mainLimit.threshold} budget.',
        amount: weeklySpending,
        createdAt: DateTime.now(),
      );

      await alertRepository.createAlert(alert);
    }
  }

  /// Check if an alert should be created for category overspending
  Future<void> checkCategoryOverspendingAlert({
    required String userId,
    required String category,
    required double categorySpending,
    required String timeFrame, // 'daily', 'weekly', 'monthly'
  }) async {
    final settings = await settingsRepository.getSettings(userId);

    if (!settings.enableCategoryAlerts) {
      return;
    }

    if (settings.isQuietHoursActive &&
        settings.notificationFrequency == 'instant') {
      return;
    }

    final categoryLimits =
        await thresholdRepository.getCategoryThresholds(userId, category);

    final timeFrameLimit = categoryLimits.firstWhere(
      (t) => t.type == timeFrame,
      orElse: () => categoryLimits.first,
    );

    if (categorySpending > timeFrameLimit.threshold) {
      final percentageOver = (((categorySpending - timeFrameLimit.threshold) /
                  timeFrameLimit.threshold) *
              100)
          .toStringAsFixed(1);

      final alert = Alert(
        id: 'alert_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        type: AlertType.categoryOverspend,
        severity: AlertSeverity.medium,
        status: AlertStatus.pending,
        title: '$category Overspending',
        description:
            'Your $category spending this $timeFrame (${timeFrameLimit.currency} $categorySpending) is ${percentageOver}% higher than your limit of ${timeFrameLimit.currency} ${timeFrameLimit.threshold}.',
        amount: categorySpending,
        category: category,
        createdAt: DateTime.now(),
      );

      await alertRepository.createAlert(alert);
    }
  }

  /// Check for recurring transaction alerts
  Future<void> checkRecurringTransactionAlert({
    required String userId,
    required String merchantName,
    required double amount,
    required String category,
  }) async {
    final settings = await settingsRepository.getSettings(userId);

    if (!settings.enableRecurringAlerts) {
      return;
    }

    // This would typically involve checking transaction history
    // For now, this is a placeholder for future implementation
  }

  /// Calculate alert severity based on how much over the limit
  AlertSeverity _calculateSeverity(
    double amount,
    double limit, {
    bool isPercentage = false,
  }) {
    final percentage = isPercentage ? amount : ((amount - limit) / limit * 100);

    if (percentage > 100) {
      return AlertSeverity.critical;
    } else if (percentage > 50) {
      return AlertSeverity.high;
    } else if (percentage > 25) {
      return AlertSeverity.medium;
    } else {
      return AlertSeverity.low;
    }
  }

  /// Clean up old dismissed alerts
  Future<void> cleanupOldAlerts(String userId, {int daysOld = 30}) async {
    await alertRepository.deleteOldDismissedAlerts(userId, daysOld);
  }
}
