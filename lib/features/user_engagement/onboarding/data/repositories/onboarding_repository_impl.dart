import 'package:secure_wealth_guardian/core/storage/user_preferences_service.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/data/models/onboarding_step_model.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/repositories/onboarding_repository.dart';

/// Implementation of OnboardingRepository
class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;
  final UserPreferencesService preferencesService;

  OnboardingRepositoryImpl({
    required this.localDataSource,
    required this.preferencesService,
  });

  @override
  Future<bool> isFirstTimeUser() async {
    return preferencesService.isFirstTimeUser();
  }

  @override
  Future<void> markAppAsOpened() async {
    await preferencesService.markAppAsOpened();
  }

  @override
  Future<List<OnboardingStep>> getOnboardingSteps(String flowType) async {
    final models = await localDataSource.getOnboardingSteps(flowType);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<OnboardingStep>> getAppTourSteps() async {
    final models = await localDataSource.getAppTourSteps();
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<OnboardingStep>> getSetupGuideSteps() async {
    final models = await localDataSource.getSetupGuideSteps();
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<OnboardingStep>> getFeatureTutorialSteps(
    String featureName,
  ) async {
    final models = await localDataSource.getFeatureTutorialSteps(featureName);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return preferencesService.isOnboardingCompleted();
  }

  @override
  Future<void> markOnboardingAsCompleted() async {
    await preferencesService.markOnboardingAsCompleted();
  }

  @override
  Future<bool> isAppTourViewed() async {
    return preferencesService.isAppTourViewed();
  }

  @override
  Future<void> markAppTourAsViewed() async {
    await preferencesService.markAppTourAsViewed();
  }

  @override
  Future<List<String>> getViewedFeatures() async {
    return preferencesService.getViewedFeatures();
  }

  @override
  Future<void> markFeatureAsViewed(String featureName) async {
    await preferencesService.markFeatureAsViewed(featureName);
  }

  @override
  Future<void> resetOnboardingData() async {
    await preferencesService.resetOnboardingPreferences();
  }
}
