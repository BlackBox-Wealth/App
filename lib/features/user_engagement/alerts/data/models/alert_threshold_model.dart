import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/alert_threshold.dart';

part 'alert_threshold_model.freezed.dart';
part 'alert_threshold_model.g.dart';

@freezed
abstract class AlertThresholdModel with _$AlertThresholdModel {
  const factory AlertThresholdModel({
    required String id,
    required String userId,
    required String name,
    required String type,
    required double threshold,
    required String currency,
    String? category,
    String? accountId,
    required bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) = _AlertThresholdModel;

  const AlertThresholdModel._();

  factory AlertThresholdModel.fromJson(Map<String, dynamic> json) =>
      _$AlertThresholdModelFromJson(json);

  AlertThreshold toDomainEntity() {
    return AlertThreshold(
      id: id,
      userId: userId,
      name: name,
      type: type,
      threshold: threshold,
      currency: currency,
      category: category,
      accountId: accountId,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      metadata: metadata,
    );
  }

  static AlertThresholdModel fromDomainEntity(AlertThreshold threshold) {
    return AlertThresholdModel(
      id: threshold.id,
      userId: threshold.userId,
      name: threshold.name,
      type: threshold.type,
      threshold: threshold.threshold,
      currency: threshold.currency,
      category: threshold.category,
      accountId: threshold.accountId,
      isActive: threshold.isActive,
      createdAt: threshold.createdAt,
      updatedAt: threshold.updatedAt,
      metadata: threshold.metadata,
    );
  }
}
