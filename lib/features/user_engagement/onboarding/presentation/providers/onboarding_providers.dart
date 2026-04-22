import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/storage/user_preferences_service.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/usecases/onboarding_usecases.dart';

// ============== SERVICE PROVIDERS ==============

/// User preferences service provider
final userPreferencesServiceProvider = Provider<UserPreferencesService>((ref) {
  return SecureUserPreferencesService();
});

/// Onboarding local datasource provider
final onboardingLocalDataSourceProvider = Provider<OnboardingLocalDataSource>((
  ref,
) {
  return OnboardingLocalDataSourceImpl();
});

// ============== REPOSITORY PROVIDER ==============

/// Onboarding repository provider
final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  final localDataSource = ref.watch(onboardingLocalDataSourceProvider);
  final preferencesService = ref.watch(userPreferencesServiceProvider);

  return OnboardingRepositoryImpl(
    localDataSource: localDataSource,
    preferencesService: preferencesService,
  );
});

// ============== USE CASE PROVIDERS ==============

final checkIfFirstTimeUserProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return CheckIfFirstTimeUserUseCase(repository: repository);
});

final getOnboardingStepsProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return GetOnboardingStepsUseCase(repository: repository);
});

final getAppTourStepsProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return GetAppTourStepsUseCase(repository: repository);
});

final getSetupGuideStepsProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return GetSetupGuideStepsUseCase(repository: repository);
});

final getFeatureTutorialStepsProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return GetFeatureTutorialStepsUseCase(repository: repository);
});

final markAppAsOpenedProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return MarkAppAsOpenedUseCase(repository: repository);
});

final markOnboardingAsCompletedProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return MarkOnboardingAsCompletedUseCase(repository: repository);
});

final markAppTourAsViewedProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return MarkAppTourAsViewedUseCase(repository: repository);
});

final markFeatureAsViewedProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return MarkFeatureAsViewedUseCase(repository: repository);
});

final getViewedFeaturesProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return GetViewedFeaturesUseCase(repository: repository);
});

final checkIfOnboardingCompletedProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return CheckIfOnboardingCompletedUseCase(repository: repository);
});

final resetOnboardingProvider = Provider((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return ResetOnboardingUseCase(repository: repository);
});

// ============== STATE NOTIFIERS ==============

/// Notifier for first time user status
class FirstTimeUserNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final useCase = ref.watch(checkIfFirstTimeUserProvider);
    return useCase();
  }
}

/// Notifier for onboarding steps (family by flow type)
class OnboardingStepsNotifier extends AsyncNotifier<List<OnboardingStep>> {
  final String flowType;
  OnboardingStepsNotifier(this.flowType);

  @override
  Future<List<OnboardingStep>> build() async {
    final useCase = ref.watch(getOnboardingStepsProvider);
    return useCase(flowType);
  }
}

/// Notifier for feature tutorial steps (family by feature name)
class FeatureTutorialStepsNotifier extends AsyncNotifier<List<OnboardingStep>> {
  final String featureName;
  FeatureTutorialStepsNotifier(this.featureName);

  @override
  Future<List<OnboardingStep>> build() async {
    final useCase = ref.watch(getFeatureTutorialStepsProvider);
    return useCase(featureName);
  }
}

/// Notifier for onboarding progress (step index)
class OnboardingProgressNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void nextStep() => state++;

  void previousStep() {
    if (state > 0) state--;
  }

  Future<void> markAppAsOpened() async => ref.read(markAppAsOpenedProvider)();

  Future<void> completeOnboarding() async =>
      ref.read(markOnboardingAsCompletedProvider)();

  Future<void> completeAppTour() async =>
      ref.read(markAppTourAsViewedProvider)();

  Future<void> markFeatureAsViewed(String featureName) async =>
      ref.read(markFeatureAsViewedProvider)(featureName);

  void reset() => state = 0;
}

// ============== PROVIDERS ==============

/// First time user status provider
final firstTimeUserProvider =
    AsyncNotifierProvider<FirstTimeUserNotifier, bool>(
      FirstTimeUserNotifier.new,
    );

/// Onboarding steps provider (family for different flow types)
final onboardingStepsProvider =
    AsyncNotifierProvider.family<
      OnboardingStepsNotifier,
      List<OnboardingStep>,
      String
    >((arg) => OnboardingStepsNotifier(arg));

/// Feature tutorial steps provider (family for different features)
final featureTutorialStepsProvider =
    AsyncNotifierProvider.family<
      FeatureTutorialStepsNotifier,
      List<OnboardingStep>,
      String
    >((arg) => FeatureTutorialStepsNotifier(arg));

/// Onboarding progress provider
final onboardingProgressProvider =
    NotifierProvider<OnboardingProgressNotifier, int>(
      OnboardingProgressNotifier.new,
    );

// ============== CONVENIENCE PROVIDERS ==============

/// Check if onboarding is needed (first time user AND not completed)
final isOnboardingNeededProvider = FutureProvider<bool>((ref) async {
  final repository = ref.watch(onboardingRepositoryProvider);
  final isFirstTime = await repository.isFirstTimeUser();
  final isCompleted = await repository.isOnboardingCompleted();
  return isFirstTime && !isCompleted;
});

/// Check if app tour should be shown (not first time but tour not viewed)
final shouldShowAppTourProvider = FutureProvider<bool>((ref) async {
  final repository = ref.watch(onboardingRepositoryProvider);
  final isFirstTime = await repository.isFirstTimeUser();
  final isTourViewed = await repository.isAppTourViewed();
  return !isFirstTime && !isTourViewed;
});

/// Get app tour steps
final appTourStepsProvider = FutureProvider<List<OnboardingStep>>((ref) async {
  final repository = ref.watch(onboardingRepositoryProvider);
  return repository.getAppTourSteps();
});

/// Get setup guide steps
final setupGuideStepsProvider = FutureProvider<List<OnboardingStep>>((
  ref,
) async {
  final repository = ref.watch(onboardingRepositoryProvider);
  return repository.getSetupGuideSteps();
});
