import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/storage/user_preferences_service.dart';
import 'package:secure_wealth_guardian/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:secure_wealth_guardian/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/usecases/onboarding_usecases.dart';

// ============== SERVICE PROVIDERS ==============

/// User preferences service provider
final userPreferencesServiceProvider = Provider<UserPreferencesService>((ref) {
  return SecureUserPreferencesService();
});

/// Onboarding local datasource provider
final onboardingLocalDataSourceProvider =
    Provider<OnboardingLocalDataSource>((ref) {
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

/// State notifier for first time user status
class FirstTimeUserNotifier extends StateNotifier<AsyncValue<bool>> {
  final CheckIfFirstTimeUserUseCase _checkIfFirstTimeUserUseCase;

  FirstTimeUserNotifier({
    required CheckIfFirstTimeUserUseCase checkIfFirstTimeUserUseCase,
  })  : _checkIfFirstTimeUserUseCase = checkIfFirstTimeUserUseCase,
        super(const AsyncValue.loading());

  /// Load first time user status
  Future<void> loadStatus() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _checkIfFirstTimeUserUseCase());
  }
}

/// State notifier for onboarding steps
class OnboardingStepsNotifier
    extends StateNotifier<AsyncValue<List<OnboardingStep>>> {
  final GetOnboardingStepsUseCase _getOnboardingStepsUseCase;

  OnboardingStepsNotifier({
    required GetOnboardingStepsUseCase getOnboardingStepsUseCase,
  })  : _getOnboardingStepsUseCase = getOnboardingStepsUseCase,
        super(const AsyncValue.loading());

  /// Load onboarding steps for a flow type
  Future<void> loadSteps(String flowType) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _getOnboardingStepsUseCase(flowType));
  }
}

/// State notifier for feature tutorial steps
class FeatureTutorialStepsNotifier
    extends StateNotifier<AsyncValue<List<OnboardingStep>>> {
  final GetFeatureTutorialStepsUseCase _getFeatureTutorialStepsUseCase;

  FeatureTutorialStepsNotifier({
    required GetFeatureTutorialStepsUseCase getFeatureTutorialStepsUseCase,
  })  : _getFeatureTutorialStepsUseCase = getFeatureTutorialStepsUseCase,
        super(const AsyncValue.loading());

  /// Load tutorial steps for a feature
  Future<void> loadSteps(String featureName) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
        () => _getFeatureTutorialStepsUseCase(featureName));
  }
}

/// State notifier for onboarding progress
class OnboardingProgressNotifier extends StateNotifier<int> {
  final MarkAppAsOpenedUseCase _markAppAsOpenedUseCase;
  final MarkOnboardingAsCompletedUseCase _markOnboardingAsCompletedUseCase;
  final MarkAppTourAsViewedUseCase _markAppTourAsViewedUseCase;
  final MarkFeatureAsViewedUseCase _markFeatureAsViewedUseCase;

  OnboardingProgressNotifier({
    required MarkAppAsOpenedUseCase markAppAsOpenedUseCase,
    required MarkOnboardingAsCompletedUseCase markOnboardingAsCompletedUseCase,
    required MarkAppTourAsViewedUseCase markAppTourAsViewedUseCase,
    required MarkFeatureAsViewedUseCase markFeatureAsViewedUseCase,
  })  : _markAppAsOpenedUseCase = markAppAsOpenedUseCase,
        _markOnboardingAsCompletedUseCase = markOnboardingAsCompletedUseCase,
        _markAppTourAsViewedUseCase = markAppTourAsViewedUseCase,
        _markFeatureAsViewedUseCase = markFeatureAsViewedUseCase,
        super(0);

  /// Move to next step
  void nextStep() {
    state++;
  }

  /// Move to previous step
  void previousStep() {
    if (state > 0) {
      state--;
    }
  }

  /// Mark app as opened (not first time)
  Future<void> markAppAsOpened() async {
    await _markAppAsOpenedUseCase();
  }

  /// Mark onboarding as completed
  Future<void> completeOnboarding() async {
    await _markOnboardingAsCompletedUseCase();
  }

  /// Mark app tour as viewed
  Future<void> completeAppTour() async {
    await _markAppTourAsViewedUseCase();
  }

  /// Mark feature as viewed
  Future<void> markFeatureAsViewed(String featureName) async {
    await _markFeatureAsViewedUseCase(featureName);
  }

  /// Reset to initial state
  void reset() {
    state = 0;
  }
}

// ============== STATE NOTIFIER PROVIDERS ==============

/// First time user status provider
final firstTimeUserProvider =
    StateNotifierProvider<FirstTimeUserNotifier, AsyncValue<bool>>((ref) {
  final useCase = ref.watch(checkIfFirstTimeUserProvider);
  return FirstTimeUserNotifier(checkIfFirstTimeUserUseCase: useCase);
});

/// Onboarding steps provider (family for different flow types)
final onboardingStepsProvider = StateNotifierProvider.family<
    OnboardingStepsNotifier, AsyncValue<List<OnboardingStep>>, String>(
  (ref, flowType) {
    final useCase = ref.watch(getOnboardingStepsProvider);
    return OnboardingStepsNotifier(getOnboardingStepsUseCase: useCase);
  },
);

/// Feature tutorial steps provider (family for different features)
final featureTutorialStepsProvider = StateNotifierProvider.family<
    FeatureTutorialStepsNotifier, AsyncValue<List<OnboardingStep>>, String>(
  (ref, featureName) {
    final useCase = ref.watch(getFeatureTutorialStepsProvider);
    return FeatureTutorialStepsNotifier(
        getFeatureTutorialStepsUseCase: useCase);
  },
);

/// Onboarding progress provider
final onboardingProgressProvider =
    StateNotifierProvider<OnboardingProgressNotifier, int>((ref) {
  final markAppAsOpened = ref.watch(markAppAsOpenedProvider);
  final markOnboardingAsCompleted =
      ref.watch(markOnboardingAsCompletedProvider);
  final markAppTourAsViewed = ref.watch(markAppTourAsViewedProvider);
  final markFeatureAsViewed = ref.watch(markFeatureAsViewedProvider);

  return OnboardingProgressNotifier(
    markAppAsOpenedUseCase: markAppAsOpened,
    markOnboardingAsCompletedUseCase: markOnboardingAsCompleted,
    markAppTourAsViewedUseCase: markAppTourAsViewed,
    markFeatureAsViewedUseCase: markFeatureAsViewed,
  );
});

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
final setupGuideStepsProvider =
    FutureProvider<List<OnboardingStep>>((ref) async {
  final repository = ref.watch(onboardingRepositoryProvider);
  return repository.getSetupGuideSteps();
});
