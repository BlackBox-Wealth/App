import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/entities/onboarding_step.dart';

part 'onboarding_step_model.freezed.dart';
part 'onboarding_step_model.g.dart';

@freezed
abstract class OnboardingStepModel with _$OnboardingStepModel {
  const factory OnboardingStepModel({
    required String id,
    required String title,
    required String description,
    @Default('info') String icon,
    @Default('#6750A4') String colorHex,
    String? imageAsset,
    @Default('Next') String ctaText,
    @Default(false) bool isLastStep,
    int? autoAdvanceDuration,
    @Default({}) Map<String, dynamic> metadata,
  }) = _OnboardingStepModel;

  factory OnboardingStepModel.fromJson(Map<String, dynamic> json) =>
      _$OnboardingStepModelFromJson(json);
}

extension OnboardingStepModelMapper on OnboardingStepModel {
  /// Convert model to domain entity
  OnboardingStep toDomainEntity() => OnboardingStep(
        id: id,
        title: title,
        description: description,
        icon: icon,
        colorHex: colorHex,
        imageAsset: imageAsset,
        ctaText: ctaText,
        isLastStep: isLastStep,
        autoAdvanceDuration: autoAdvanceDuration,
        metadata: metadata,
      );
}

extension OnboardingStepMapper on OnboardingStep {
  /// Convert domain entity to model
  OnboardingStepModel toModel() => OnboardingStepModel(
        id: id,
        title: title,
        description: description,
        icon: icon,
        colorHex: colorHex,
        imageAsset: imageAsset,
        ctaText: ctaText,
        isLastStep: isLastStep,
        autoAdvanceDuration: autoAdvanceDuration,
        metadata: metadata,
      );
}
