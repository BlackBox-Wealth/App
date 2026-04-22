import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_action.dart';

part 'wealth_action_model.freezed.dart';
part 'wealth_action_model.g.dart';

/// Data model for wealth action with JSON serialization
@freezed
abstract class WealthActionModel with _$WealthActionModel {
  const factory WealthActionModel({
    required String id,
    required String userId,
    required String category,
    required String title,
    required String description,
    required String actionType,
    required double priority,
    required String status,
    required double estimatedMonthlyImpact,
    required double estimatedAnnualImpact,
    required String timeline,
    required String targetMetric,
    required double? currentValue,
    required double? targetValue,
    required DateTime createdAt,
    required DateTime? completedAt,
    required int? estimatedEffortMinutes,
    required bool requiresExternalSetup,
    required String? relatedGoalId,
  }) = _WealthActionModel;

  factory WealthActionModel.fromJson(Map<String, dynamic> json) =>
      _$WealthActionModelFromJson(json);
}

extension WealthActionModelX on WealthActionModel {
  /// Convert data model to domain entity
  WealthAction toDomainEntity() {
    return WealthAction(
      id: id,
      userId: userId,
      category: category,
      title: title,
      description: description,
      actionType: actionType,
      priority: priority,
      status: status,
      estimatedMonthlyImpact: estimatedMonthlyImpact,
      estimatedAnnualImpact: estimatedAnnualImpact,
      timeline: timeline,
      targetMetric: targetMetric,
      currentValue: currentValue,
      targetValue: targetValue,
      createdAt: createdAt,
      completedAt: completedAt,
      estimatedEffortMinutes: estimatedEffortMinutes,
      requiresExternalSetup: requiresExternalSetup,
      relatedGoalId: relatedGoalId,
    );
  }
}
