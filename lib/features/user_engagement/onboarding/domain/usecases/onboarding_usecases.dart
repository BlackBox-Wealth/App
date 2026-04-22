import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/repositories/onboarding_repository.dart';

/// Use case to check if this is a first-time user
class CheckIfFirstTimeUserUseCase {
  final OnboardingRepository repository;

  CheckIfFirstTimeUserUseCase({required this.repository});

  Future<bool> call() => repository.isFirstTimeUser();
}

/// Use case to get onboarding steps
class GetOnboardingStepsUseCase {
  final OnboardingRepository repository;

  GetOnboardingStepsUseCase({required this.repository});

  Future<List<OnboardingStep>> call(String flowType) =>
      repository.getOnboardingSteps(flowType);
}

/// Use case to get app tour steps
class GetAppTourStepsUseCase {
  final OnboardingRepository repository;

  GetAppTourStepsUseCase({required this.repository});

  Future<List<OnboardingStep>> call() => repository.getAppTourSteps();
}

/// Use case to get setup guide steps
class GetSetupGuideStepsUseCase {
  final OnboardingRepository repository;

  GetSetupGuideStepsUseCase({required this.repository});

  Future<List<OnboardingStep>> call() => repository.getSetupGuideSteps();
}

/// Use case to get feature-specific tutorial steps
class GetFeatureTutorialStepsUseCase {
  final OnboardingRepository repository;

  GetFeatureTutorialStepsUseCase({required this.repository});

  Future<List<OnboardingStep>> call(String featureName) =>
      repository.getFeatureTutorialSteps(featureName);
}

/// Use case to mark app as opened
class MarkAppAsOpenedUseCase {
  final OnboardingRepository repository;

  MarkAppAsOpenedUseCase({required this.repository});

  Future<void> call() => repository.markAppAsOpened();
}

/// Use case to mark onboarding as completed
class MarkOnboardingAsCompletedUseCase {
  final OnboardingRepository repository;

  MarkOnboardingAsCompletedUseCase({required this.repository});

  Future<void> call() => repository.markOnboardingAsCompleted();
}

/// Use case to mark app tour as viewed
class MarkAppTourAsViewedUseCase {
  final OnboardingRepository repository;

  MarkAppTourAsViewedUseCase({required this.repository});

  Future<void> call() => repository.markAppTourAsViewed();
}

/// Use case to mark a feature as viewed
class MarkFeatureAsViewedUseCase {
  final OnboardingRepository repository;

  MarkFeatureAsViewedUseCase({required this.repository});

  Future<void> call(String featureName) =>
      repository.markFeatureAsViewed(featureName);
}

/// Use case to get viewed features
class GetViewedFeaturesUseCase {
  final OnboardingRepository repository;

  GetViewedFeaturesUseCase({required this.repository});

  Future<List<String>> call() => repository.getViewedFeatures();
}

/// Use case to check if onboarding is completed
class CheckIfOnboardingCompletedUseCase {
  final OnboardingRepository repository;

  CheckIfOnboardingCompletedUseCase({required this.repository});

  Future<bool> call() => repository.isOnboardingCompleted();
}

/// Use case to reset onboarding (for testing)
class ResetOnboardingUseCase {
  final OnboardingRepository repository;

  ResetOnboardingUseCase({required this.repository});

  Future<void> call() => repository.resetOnboardingData();
}
