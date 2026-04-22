import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/entities/onboarding_step.dart';

/// Repository for managing onboarding data and preferences
abstract class OnboardingRepository {
  /// Check if user is a first-time user
  Future<bool> isFirstTimeUser();

  /// Mark app as opened (not first time anymore)
  Future<void> markAppAsOpened();

  /// Get onboarding steps for a specific flow
  Future<List<OnboardingStep>> getOnboardingSteps(String flowType);

  /// Get app tour steps
  Future<List<OnboardingStep>> getAppTourSteps();

  /// Get setup guide steps
  Future<List<OnboardingStep>> getSetupGuideSteps();

  /// Get feature-specific tutorial steps
  Future<List<OnboardingStep>> getFeatureTutorialSteps(String featureName);

  /// Check if onboarding has been completed
  Future<bool> isOnboardingCompleted();

  /// Mark onboarding as completed
  Future<void> markOnboardingAsCompleted();

  /// Check if app tour has been viewed
  Future<bool> isAppTourViewed();

  /// Mark app tour as viewed
  Future<void> markAppTourAsViewed();

  /// Get list of features the user has already seen tutorials for
  Future<List<String>> getViewedFeatures();

  /// Mark a feature as viewed
  Future<void> markFeatureAsViewed(String featureName);

  /// Reset all onboarding data (for testing)
  Future<void> resetOnboardingData();
}
