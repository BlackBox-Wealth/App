import '../entities/alert.dart';
import '../repositories/alert_repository.dart';

// Alert Management Use Cases

class CreateAlert {
  final AlertRepository repository;
  CreateAlert(this.repository);

  Future<void> call(Alert alert) async {
    return repository.createAlert(alert);
  }
}

class GetAllAlerts {
  final AlertRepository repository;
  GetAllAlerts(this.repository);

  Future<List<Alert>> call(String userId) async {
    return repository.getAllAlerts(userId);
  }
}

class GetPendingAlerts {
  final AlertRepository repository;
  GetPendingAlerts(this.repository);

  Future<List<Alert>> call(String userId) async {
    return repository.getPendingAlerts(userId);
  }
}

class GetRecentAlerts {
  final AlertRepository repository;
  GetRecentAlerts(this.repository);

  Future<List<Alert>> call(String userId, {int limit = 20}) async {
    return repository.getRecentAlerts(userId, limit: limit);
  }
}

class GetAlertsByType {
  final AlertRepository repository;
  GetAlertsByType(this.repository);

  Future<List<Alert>> call(String userId, String type) async {
    return repository.getAlertsByType(userId, type);
  }
}

class GetAlertsBySeverity {
  final AlertRepository repository;
  GetAlertsBySeverity(this.repository);

  Future<List<Alert>> call(String userId, String severity) async {
    return repository.getAlertsBySeverity(userId, severity);
  }
}

class MarkAlertAsViewed {
  final AlertRepository repository;
  MarkAlertAsViewed(this.repository);

  Future<void> call(String alertId) async {
    return repository.markAlertAsViewed(alertId);
  }
}

class DismissAlert {
  final AlertRepository repository;
  DismissAlert(this.repository);

  Future<void> call(String alertId) async {
    return repository.dismissAlert(alertId);
  }
}

class DeleteAlert {
  final AlertRepository repository;
  DeleteAlert(this.repository);

  Future<void> call(String alertId) async {
    return repository.deleteAlert(alertId);
  }
}

class GetPendingAlertCount {
  final AlertRepository repository;
  GetPendingAlertCount(this.repository);

  Future<int> call(String userId) async {
    return repository.getPendingAlertCount(userId);
  }
}

class DeleteOldDismissedAlerts {
  final AlertRepository repository;
  DeleteOldDismissedAlerts(this.repository);

  Future<void> call(String userId, int daysOld) async {
    return repository.deleteOldDismissedAlerts(userId, daysOld);
  }
}
