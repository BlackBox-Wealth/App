import '../entities/alert_threshold.dart';
import '../repositories/alert_threshold_repository.dart';

// Threshold Management Use Cases

class CreateAlertThreshold {
  final AlertThresholdRepository repository;
  CreateAlertThreshold(this.repository);

  Future<void> call(AlertThreshold threshold) async {
    return repository.createThreshold(threshold);
  }
}

class GetAllThresholds {
  final AlertThresholdRepository repository;
  GetAllThresholds(this.repository);

  Future<List<AlertThreshold>> call(String userId) async {
    return repository.getAllThresholds(userId);
  }
}

class GetThresholdById {
  final AlertThresholdRepository repository;
  GetThresholdById(this.repository);

  Future<AlertThreshold?> call(String thresholdId) async {
    return repository.getThresholdById(thresholdId);
  }
}

class UpdateAlertThreshold {
  final AlertThresholdRepository repository;
  UpdateAlertThreshold(this.repository);

  Future<void> call(AlertThreshold threshold) async {
    return repository.updateThreshold(threshold);
  }
}

class DeleteAlertThreshold {
  final AlertThresholdRepository repository;
  DeleteAlertThreshold(this.repository);

  Future<void> call(String thresholdId) async {
    return repository.deleteThreshold(thresholdId);
  }
}

class GetDailyLimitThreshold {
  final AlertThresholdRepository repository;
  GetDailyLimitThreshold(this.repository);

  Future<AlertThreshold?> call(String userId) async {
    return repository.getDailyLimitThreshold(userId);
  }
}

class GetPerTransactionLimitThreshold {
  final AlertThresholdRepository repository;
  GetPerTransactionLimitThreshold(this.repository);

  Future<AlertThreshold?> call(String userId) async {
    return repository.getPerTransactionLimitThreshold(userId);
  }
}

class GetCategoryThresholds {
  final AlertThresholdRepository repository;
  GetCategoryThresholds(this.repository);

  Future<List<AlertThreshold>> call(String userId, String category) async {
    return repository.getCategoryThresholds(userId, category);
  }
}
