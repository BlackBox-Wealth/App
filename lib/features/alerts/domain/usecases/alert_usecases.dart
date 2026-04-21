import '../entities/alert.dart';
import '../repositories/alert_repository.dart';

// Alert Management Use Cases

class GetSecurityAlerts {
  final AlertRepository repository;
  GetSecurityAlerts(this.repository);

  Future<List<Alert>> call({bool? isRead}) async {
    return repository.getSecurityAlerts(isRead: isRead);
  }
}

class MarkAlertAsRead {
  final AlertRepository repository;
  MarkAlertAsRead(this.repository);

  Future<void> call(String alertId) async {
    return repository.markAsRead(alertId);
  }
}

class GetUnreadAlertCount {
  final AlertRepository repository;
  GetUnreadAlertCount(this.repository);

  Future<int> call() async {
    return repository.getUnreadCount();
  }
}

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

  Future<List<Alert>> call() async {
    return repository.getAllAlerts();
  }
}

class GetPendingAlerts {
  final AlertRepository repository;
  GetPendingAlerts(this.repository);

  Future<List<Alert>> call() async {
    return repository.getPendingAlerts();
  }
}

class GetRecentAlerts {
  final AlertRepository repository;
  GetRecentAlerts(this.repository);

  Future<List<Alert>> call({int limit = 20}) async {
    return repository.getRecentAlerts(limit: limit);
  }
}

class GetAlertsByType {
  final AlertRepository repository;
  GetAlertsByType(this.repository);

  Future<List<Alert>> call(String type) async {
    return repository.getAlertsByType(type);
  }
}

class GetAlertsBySeverity {
  final AlertRepository repository;
  GetAlertsBySeverity(this.repository);

  Future<List<Alert>> call(String severity) async {
    return repository.getAlertsBySeverity(severity);
  }
}

class MarkAlertAsViewed {
  final AlertRepository repository;
  MarkAlertAsViewed(this.repository);

  Future<void> call(String alertId) async {
    return repository.markAsRead(alertId);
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

  Future<int> call() async {
    return repository.getPendingAlertCount();
  }
}
