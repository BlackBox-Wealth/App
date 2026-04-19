import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/alert.dart';

part 'alert_model.freezed.dart';
part 'alert_model.g.dart';

@freezed
class AlertModel with _$AlertModel {
  const factory AlertModel({
    required String id,
    required String userId,
    required String type,
    required String severity,
    required String status,
    required String title,
    required String description,
    required double amount,
    String? category,
    String? merchantName,
    String? accountId,
    String? transactionId,
    required DateTime createdAt,
    DateTime? viewedAt,
    DateTime? dismissedAt,
    Map<String, dynamic>? metadata,
  }) = _AlertModel;

  const AlertModel._();

  factory AlertModel.fromJson(Map<String, dynamic> json) =>
      _$AlertModelFromJson(json);

  AlertType _parseAlertType(String type) {
    return AlertType.values.firstWhere((e) => e.name == type);
  }

  AlertSeverity _parseAlertSeverity(String severity) {
    return AlertSeverity.values.firstWhere((e) => e.name == severity);
  }

  AlertStatus _parseAlertStatus(String status) {
    return AlertStatus.values.firstWhere((e) => e.name == status);
  }

  Alert toDomainEntity() {
    return Alert(
      id: id,
      userId: userId,
      type: _parseAlertType(type),
      severity: _parseAlertSeverity(severity),
      status: _parseAlertStatus(status),
      title: title,
      description: description,
      amount: amount,
      category: category,
      merchantName: merchantName,
      accountId: accountId,
      transactionId: transactionId,
      createdAt: createdAt,
      viewedAt: viewedAt,
      dismissedAt: dismissedAt,
      metadata: metadata,
    );
  }

  static AlertModel fromDomainEntity(Alert alert) {
    return AlertModel(
      id: alert.id,
      userId: alert.userId,
      type: alert.type.name,
      severity: alert.severity.name,
      status: alert.status.name,
      title: alert.title,
      description: alert.description,
      amount: alert.amount,
      category: alert.category,
      merchantName: alert.merchantName,
      accountId: alert.accountId,
      transactionId: alert.transactionId,
      createdAt: alert.createdAt,
      viewedAt: alert.viewedAt,
      dismissedAt: alert.dismissedAt,
      metadata: alert.metadata,
    );
  }
}
