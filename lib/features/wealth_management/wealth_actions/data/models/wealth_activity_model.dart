import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_activity.dart';

part 'wealth_activity_model.freezed.dart';
part 'wealth_activity_model.g.dart';

@freezed
abstract class WealthActivityModel with _$WealthActivityModel {
  const WealthActivityModel._();

  const factory WealthActivityModel({
    required String id,
    required String userId,
    required String type,
    required String title,
    required String description,
    required String category,
    required List<ActivityStepModel> steps,
    required String status,
    required int currentStepIndex,
    required Map<String, dynamic> data,
    required DateTime createdAt,
    required DateTime? startedAt,
    required DateTime? completedAt,
    required String? relatedActionId,
    @JsonKey(name: 'required') required bool isRequired,
    required int estimatedMinutes,
  }) = _WealthActivityModel;

  factory WealthActivityModel.fromJson(Map<String, dynamic> json) =>
      _$WealthActivityModelFromJson(json);
}

extension WealthActivityModelX on WealthActivityModel {
  static WealthActivityModel fromEntity(WealthActivity entity) {
    return WealthActivityModel(
      id: entity.id,
      userId: entity.userId,
      type: entity.type,
      title: entity.title,
      description: entity.description,
      category: entity.category,
      steps: entity.steps
          .map((step) => ActivityStepModelX.fromEntity(step))
          .toList(),
      status: entity.status,
      currentStepIndex: entity.currentStepIndex,
      data: entity.data,
      createdAt: entity.createdAt,
      startedAt: entity.startedAt,
      completedAt: entity.completedAt,
      relatedActionId: entity.relatedActionId,
      isRequired: entity.required,
      estimatedMinutes: entity.estimatedMinutes,
    );
  }

  WealthActivity toDomainEntity() {
    return WealthActivity(
      id: id,
      userId: userId,
      type: type,
      title: title,
      description: description,
      category: category,
      steps: steps.map((step) => step.toDomainEntity()).toList(),
      status: status,
      currentStepIndex: currentStepIndex,
      data: data,
      createdAt: createdAt,
      startedAt: startedAt,
      completedAt: completedAt,
      relatedActionId: relatedActionId,
      required: isRequired,
      estimatedMinutes: estimatedMinutes,
    );
  }
}

@freezed
abstract class ActivityStepModel with _$ActivityStepModel {
  const ActivityStepModel._();

  const factory ActivityStepModel({
    required int index,
    required String title,
    required String description,
    required String type,
    required Map<String, dynamic> fields,
    @JsonKey(name: 'required') required bool isRequired,
    required String? helpText,
    required String? icon,
  }) = _ActivityStepModel;

  factory ActivityStepModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityStepModelFromJson(json);
}

extension ActivityStepModelX on ActivityStepModel {
  static ActivityStepModel fromEntity(ActivityStep entity) {
    return ActivityStepModel(
      index: entity.index,
      title: entity.title,
      description: entity.description,
      type: entity.type,
      fields: entity.fields,
      isRequired: entity.required,
      helpText: entity.helpText,
      icon: entity.icon,
    );
  }

  ActivityStep toDomainEntity() {
    return ActivityStep(
      index: index,
      title: title,
      description: description,
      type: type,
      fields: fields,
      required: isRequired,
      helpText: helpText,
      icon: icon,
    );
  }
}

@freezed
abstract class ActivityProgressModel with _$ActivityProgressModel {
  const ActivityProgressModel._();

  const factory ActivityProgressModel({
    required String activityId,
    required String userId,
    required int currentStep,
    required Map<String, dynamic> completedSteps,
    required DateTime startedAt,
    required DateTime? lastUpdatedAt,
    required bool abandoned,
  }) = _ActivityProgressModel;

  factory ActivityProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityProgressModelFromJson(json);
}

extension ActivityProgressModelX on ActivityProgressModel {
  static ActivityProgressModel fromEntity(ActivityProgress entity) {
    return ActivityProgressModel(
      activityId: entity.activityId,
      userId: entity.userId,
      currentStep: entity.currentStep,
      completedSteps: entity.completedSteps,
      startedAt: entity.startedAt,
      lastUpdatedAt: entity.lastUpdatedAt,
      abandoned: entity.abandoned,
    );
  }

  ActivityProgress toDomainEntity() {
    return ActivityProgress(
      activityId: activityId,
      userId: userId,
      currentStep: currentStep,
      completedSteps: completedSteps,
      startedAt: startedAt,
      lastUpdatedAt: lastUpdatedAt,
      abandoned: abandoned,
    );
  }
}
