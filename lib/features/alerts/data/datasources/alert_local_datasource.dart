import '../models/alert_model.dart';

abstract class AlertLocalDataSource {
  Future<void> createAlert(AlertModel alert);
  Future<List<AlertModel>> getAllAlerts(String userId);
  Future<List<AlertModel>> getPendingAlerts(String userId);
  Future<void> markAlertAsViewed(String alertId);
  Future<void> dismissAlert(String alertId);
  Future<void> deleteAlert(String alertId);
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld);
  Future<List<AlertModel>> getAlertsByType(String userId, String type);
  Future<List<AlertModel>> getAlertsBySeverity(String userId, String severity);
  Future<List<AlertModel>> getRecentAlerts(String userId, {int limit = 20});
  Future<int> getPendingAlertCount(String userId);
}

class AlertLocalDataSourceImpl implements AlertLocalDataSource {
  final Map<String, List<AlertModel>> _alertsStore = {};
  final Map<String, List<AlertModel>> _dismissedAlertsStore = {};

  AlertLocalDataSourceImpl() {
    _initializeMockData();
  }

  void _initializeMockData() {
    const userId = 'user_123';
    _alertsStore[userId] = [
      AlertModel(
        id: 'alert_001',
        userId: userId,
        alertType: 'large_transaction',
        severity: 'high',
        status: 'pending',
        isRead: false,
        title: 'Large Transaction Detected',
        description:
            'You made a transaction of ₹45,000 at MG Road Electronics. This is higher than your typical spending.',
        amount: 45000,
        category: 'Electronics',
        merchantName: 'MG Road Electronics',
        accountId: 'account_001',
        transactionId: 'txn_001',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AlertModel(
        id: 'alert_002',
        userId: userId,
        alertType: 'overspending',
        severity: 'critical',
        status: 'pending',
        isRead: false,
        title: 'Daily Spending Limit Exceeded',
        description:
            'You have exceeded your daily spending limit of ₹50,000. Current spend: ₹67,500',
        amount: 17500,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      AlertModel(
        id: 'alert_003',
        userId: userId,
        alertType: 'category_overspend',
        severity: 'medium',
        status: 'pending',
        isRead: false,
        title: 'Food & Dining Overspending',
        description:
            'Your Food & Dining spending this week (₹8,750) is 45% higher than your average (₹6,000).',
        amount: 8750,
        category: 'Food & Dining',
        createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      AlertModel(
        id: 'alert_004',
        userId: userId,
        alertType: 'budget_exceeded',
        severity: 'high',
        status: 'read',
        isRead: true,
        title: 'Monthly Budget Alert',
        description:
            'Your monthly spending budget has exceeded by 28%. You have spent ₹1,28,000 out of ₹1,00,000 budget.',
        amount: 1280000,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        readAt: DateTime.now().subtract(const Duration(hours: 12)),
      ),
      AlertModel(
        id: 'alert_005',
        userId: userId,
        alertType: 'large_transaction',
        severity: 'high',
        status: 'read',
        isRead: true,
        title: 'Large Transaction Detected',
        description:
            'You made a transaction of ₹35,000 at Premium Cinema. This is higher than your typical spending.',
        amount: 35000,
        category: 'Entertainment',
        merchantName: 'Premium Cinema',
        accountId: 'account_001',
        transactionId: 'txn_002',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        readAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      AlertModel(
        id: 'alert_006',
        userId: userId,
        alertType: 'recurring_alert',
        severity: 'low',
        status: 'read',
        isRead: true,
        title: 'Subscription Renewal Coming',
        description:
            'Your Netflix subscription will renew on 25th April 2026 for ₹499',
        amount: 499,
        category: 'Subscriptions',
        merchantName: 'Netflix',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        readAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    _dismissedAlertsStore[userId] = [
      AlertModel(
        id: 'alert_101',
        userId: userId,
        alertType: 'large_transaction',
        severity: 'medium',
        status: 'dismissed',
        isRead: true,
        title: 'Large Transaction Detected',
        description:
            'You made a transaction of ₹22,000 at Amazon. This is higher than your typical spending.',
        amount: 22000,
        category: 'Shopping',
        merchantName: 'Amazon',
        accountId: 'account_001',
        transactionId: 'txn_003',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      AlertModel(
        id: 'alert_102',
        userId: userId,
        alertType: 'category_overspend',
        severity: 'low',
        status: 'dismissed',
        isRead: true,
        title: 'Travel Spending Alert',
        description:
            'Your Travel spending this week (₹15,000) has increased. Keep monitoring.',
        amount: 15000,
        category: 'Travel',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
    ];
  }

  @override
  Future<void> createAlert(AlertModel alert) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final userId = alert.userId ?? '';
    if (!_alertsStore.containsKey(userId)) {
      _alertsStore[userId] = [];
    }
    _alertsStore[userId]!.insert(0, alert);
  }

  @override
  Future<List<AlertModel>> getAllAlerts(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      ...(_alertsStore[userId] ?? []),
      ...(_dismissedAlertsStore[userId] ?? []),
    ];
  }

  @override
  Future<List<AlertModel>> getPendingAlerts(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return (_alertsStore[userId] ?? [])
        .where((alert) => !alert.isRead)
        .toList();
  }

  @override
  Future<void> markAlertAsViewed(String alertId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final alerts in _alertsStore.values) {
      for (int i = 0; i < alerts.length; i++) {
        if (alerts[i].id == alertId) {
          alerts[i] = alerts[i].copyWith(
            status: 'read',
            isRead: true,
            readAt: DateTime.now(),
          );
          return;
        }
      }
    }
  }

  @override
  Future<void> dismissAlert(String alertId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final userId in _alertsStore.keys) {
      final alerts = _alertsStore[userId]!;
      for (int i = 0; i < alerts.length; i++) {
        if (alerts[i].id == alertId) {
          final dismissedAlert = alerts[i].copyWith(
            status: 'dismissed',
            isRead: true,
          );
          alerts.removeAt(i);
          _dismissedAlertsStore.putIfAbsent(userId, () => []);
          _dismissedAlertsStore[userId]!.insert(0, dismissedAlert);
          return;
        }
      }
    }
  }

  @override
  Future<void> deleteAlert(String alertId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final alerts in _alertsStore.values) {
      alerts.removeWhere((alert) => alert.id == alertId);
    }
    for (final alerts in _dismissedAlertsStore.values) {
      alerts.removeWhere((alert) => alert.id == alertId);
    }
  }

  @override
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final cutoffDate = DateTime.now().subtract(Duration(days: daysOld));
    _dismissedAlertsStore[userId]?.removeWhere((alert) {
      final dismissedAt = alert.readAt;
      return dismissedAt != null && dismissedAt.isBefore(cutoffDate);
    });
  }

  @override
  Future<List<AlertModel>> getAlertsByType(String userId, String type) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return getAllAlerts(
      userId,
    ).then((alerts) => alerts.where((alert) => alert.alertType == type).toList());
  }

  @override
  Future<List<AlertModel>> getAlertsBySeverity(
    String userId,
    String severity,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return getAllAlerts(userId).then(
      (alerts) => alerts.where((alert) => alert.severity == severity).toList(),
    );
  }

  @override
  Future<List<AlertModel>> getRecentAlerts(
    String userId, {
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final allAlerts = await getAllAlerts(userId);
    allAlerts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return allAlerts.take(limit).toList();
  }

  @override
  Future<int> getPendingAlertCount(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final pending = await getPendingAlerts(userId);
    return pending.length;
  }
}
