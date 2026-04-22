import '../models/alert_threshold_model.dart';

abstract class AlertThresholdLocalDataSource {
  Future<void> createThreshold(AlertThresholdModel threshold);
  Future<List<AlertThresholdModel>> getAllThresholds(String userId);
  Future<AlertThresholdModel?> getThresholdById(String thresholdId);
  Future<void> updateThreshold(AlertThresholdModel threshold);
  Future<void> deleteThreshold(String thresholdId);
  Future<List<AlertThresholdModel>> getThresholdsByType(
      String userId, String type);
  Future<List<AlertThresholdModel>> getCategoryThresholds(
      String userId, String category);
  Future<List<AlertThresholdModel>> getAccountThresholds(
      String userId, String accountId);
  Future<AlertThresholdModel?> getDailyLimitThreshold(String userId);
  Future<AlertThresholdModel?> getPerTransactionLimitThreshold(String userId);
}

class AlertThresholdLocalDataSourceImpl
    implements AlertThresholdLocalDataSource {
  final Map<String, List<AlertThresholdModel>> _thresholdsStore = {};

  AlertThresholdLocalDataSourceImpl() {
    _initializeMockData();
  }

  void _initializeMockData() {
    const userId = 'user_123';
    _thresholdsStore[userId] = [
      AlertThresholdModel(
        id: 'threshold_001',
        userId: userId,
        name: 'Daily Spending Limit',
        type: 'daily',
        threshold: 50000,
        currency: 'INR',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_002',
        userId: userId,
        name: 'Weekly Spending Limit',
        type: 'weekly',
        threshold: 250000,
        currency: 'INR',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_003',
        userId: userId,
        name: 'Monthly Spending Limit',
        type: 'monthly',
        threshold: 1000000,
        currency: 'INR',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_004',
        userId: userId,
        name: 'Single Transaction Limit',
        type: 'perTransaction',
        threshold: 100000,
        currency: 'INR',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_005',
        userId: userId,
        name: 'Food & Dining Weekly Limit',
        type: 'weekly',
        threshold: 15000,
        currency: 'INR',
        category: 'Food & Dining',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_006',
        userId: userId,
        name: 'Shopping Monthly Limit',
        type: 'monthly',
        threshold: 50000,
        currency: 'INR',
        category: 'Shopping',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
      AlertThresholdModel(
        id: 'threshold_007',
        userId: userId,
        name: 'Entertainment Weekly Limit',
        type: 'weekly',
        threshold: 20000,
        currency: 'INR',
        category: 'Entertainment',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  @override
  Future<void> createThreshold(AlertThresholdModel threshold) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final userId = threshold.userId;
    if (!_thresholdsStore.containsKey(userId)) {
      _thresholdsStore[userId] = [];
    }
    _thresholdsStore[userId]!.add(threshold);
  }

  @override
  Future<List<AlertThresholdModel>> getAllThresholds(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _thresholdsStore[userId] ?? [];
  }

  @override
  Future<AlertThresholdModel?> getThresholdById(String thresholdId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final thresholds in _thresholdsStore.values) {
      for (final threshold in thresholds) {
        if (threshold.id == thresholdId) {
          return threshold;
        }
      }
    }
    return null;
  }

  @override
  Future<void> updateThreshold(AlertThresholdModel threshold) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final userId = threshold.userId;
    if (_thresholdsStore.containsKey(userId)) {
      final index =
          _thresholdsStore[userId]!.indexWhere((t) => t.id == threshold.id);
      if (index != -1) {
        _thresholdsStore[userId]![index] = threshold;
      }
    }
  }

  @override
  Future<void> deleteThreshold(String thresholdId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final thresholds in _thresholdsStore.values) {
      thresholds.removeWhere((t) => t.id == thresholdId);
    }
  }

  @override
  Future<List<AlertThresholdModel>> getThresholdsByType(
      String userId, String type) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final thresholds = _thresholdsStore[userId] ?? [];
    return thresholds.where((t) => t.type == type).toList();
  }

  @override
  Future<List<AlertThresholdModel>> getCategoryThresholds(
      String userId, String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final thresholds = _thresholdsStore[userId] ?? [];
    return thresholds.where((t) => t.category == category).toList();
  }

  @override
  Future<List<AlertThresholdModel>> getAccountThresholds(
      String userId, String accountId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final thresholds = _thresholdsStore[userId] ?? [];
    return thresholds.where((t) => t.accountId == accountId).toList();
  }

  @override
  Future<AlertThresholdModel?> getDailyLimitThreshold(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final thresholds = _thresholdsStore[userId] ?? [];
    try {
      return thresholds.firstWhere(
        (t) => t.type == 'daily' && t.category == null,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<AlertThresholdModel?> getPerTransactionLimitThreshold(
      String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final thresholds = _thresholdsStore[userId] ?? [];
    try {
      return thresholds.firstWhere((t) => t.type == 'perTransaction');
    } catch (e) {
      return null;
    }
  }
}
