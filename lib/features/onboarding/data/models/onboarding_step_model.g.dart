// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_step_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OnboardingStepModel _$OnboardingStepModelFromJson(Map<String, dynamic> json) =>
    _OnboardingStepModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String? ?? 'info',
      colorHex: json['colorHex'] as String? ?? '#6750A4',
      imageAsset: json['imageAsset'] as String?,
      ctaText: json['ctaText'] as String? ?? 'Next',
      isLastStep: json['isLastStep'] as bool? ?? false,
      autoAdvanceDuration: (json['autoAdvanceDuration'] as num?)?.toInt(),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$OnboardingStepModelToJson(
        _OnboardingStepModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'icon': instance.icon,
      'colorHex': instance.colorHex,
      'imageAsset': instance.imageAsset,
      'ctaText': instance.ctaText,
      'isLastStep': instance.isLastStep,
      'autoAdvanceDuration': instance.autoAdvanceDuration,
      'metadata': instance.metadata,
    };
