import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_step.freezed.dart';

/// Represents a single step in the onboarding process
@freezed
abstract class OnboardingStep with _$OnboardingStep {
  const factory OnboardingStep({
    /// Unique identifier for this step
    required String id,

    /// Title of the onboarding step
    required String title,

    /// Description/content of the step
    required String description,

    /// Icon name or asset path for the step
    @Default('info') String icon,

    /// Color hex code for the step (Material3 color scheme)
    @Default('#6750A4') String colorHex,

    /// Image asset path (optional)
    String? imageAsset,

    /// Call-to-action button text
    @Default('Next') String ctaText,

    /// Whether this is the last step
    @Default(false) bool isLastStep,

    /// Duration to display this step (in seconds, null = no auto-advance)
    int? autoAdvanceDuration,

    /// Additional data/metadata for the step
    @Default({}) Map<String, dynamic> metadata,
  }) = _OnboardingStep;
}

/// Categories of onboarding
enum OnboardingCategory {
  appTour, // General app tour for first-time users
  featureTour, // Specific feature walkthroughs
  accountSetup, // Account/profile setup
}

/// Different onboarding flows
abstract class OnboardingFlowType {
  static const String firstTime = 'first_time';
  static const String appTour = 'app_tour';
  static const String setupGuide = 'setup_guide';
  static const String featureTutorial = 'feature_tutorial';
}
