# 🎓 Onboarding Feature - Quick Reference

## Fastest Integration

### 1. Show Welcome Onboarding for First-Time Users
```dart
// In your app initialization or splash screen
final isFirstTime = await ref.watch(firstTimeUserProvider).value;
if (isFirstTime) {
  context.go(OnboardingRoutes.onboarding);
} else {
  context.go('/home');
}
```

### 2. Show App Tour After First Onboarding
```dart
// After user completes onboarding
final shouldShowTour = await ref.watch(shouldShowAppTourProvider).value;
if (shouldShowTour) {
  context.go(OnboardingRoutes.appTour);
}
```

### 3. Show Feature-Specific Tutorial
```dart
// When user opens a feature for the first time
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => FeatureTutorialScreen(
      featureName: 'wealth_actions',
    ),
  ),
);
```

---

## Routes

| Route | Purpose | Screen |
|-------|---------|--------|
| `/onboarding` | Welcome flow (4 steps) | OnboardingScreen |
| `/app-tour` | Feature tour (5 steps) | AppTourScreen |
| `/feature-tutorial?feature=<name>` | Feature tutorial | FeatureTutorialScreen |

---

## Onboarding Steps

### Welcome Onboarding (4 Steps)
1. Welcome to SecureWealth
2. Smart Recommendations
3. Track Your Progress
4. Secure & Private

### App Tour (5 Steps)
1. Dashboard Overview
2. Accounts & Cards
3. Market Insights
4. Spending & Savings
5. Wealth Building

### Feature Tutorials Available
- `wealth_actions` → 4 steps
- `spending_trends` → 3 steps
- `portfolio` → 3 steps
- `stocks` → 3 steps

---

## Riverpod Providers

### Check First-Time Status
```dart
final isFirstTime = ref.watch(firstTimeUserProvider);

isFirstTime.when(
  loading: () => LoadingWidget(),
  error: (e, st) => SizedBox.shrink(),
  data: (isFirst) => isFirst ? ShowOnboarding() : ShowHome(),
);
```

### Check if Onboarding is Needed
```dart
final needed = ref.watch(isOnboardingNeededProvider);
// Returns true if: first time user AND onboarding not completed
```

### Check if App Tour Should Be Shown
```dart
final showTour = ref.watch(shouldShowAppTourProvider);
// Returns true if: not first time AND tour not viewed yet
```

### Get Onboarding Steps
```dart
final steps = ref.watch(onboardingStepsProvider('first_time'));
// flowType: 'first_time', 'app_tour', 'setup_guide'
```

### Get Feature Tutorial Steps
```dart
final steps = ref.watch(featureTutorialStepsProvider('wealth_actions'));
// For any feature name
```

### Track Progress Through Onboarding
```dart
final stepIndex = ref.watch(onboardingProgressProvider);
final notifier = ref.read(onboardingProgressProvider.notifier);

// Move through steps
notifier.nextStep();
notifier.previousStep();

// Complete onboarding
await notifier.markAppAsOpened();
await notifier.completeOnboarding();
await notifier.completeAppTour();

// Mark feature as viewed
await notifier.markFeatureAsViewed('wealth_actions');
```

---

## Key Methods

### OnboardingProgressNotifier
```dart
void nextStep()                              // Go to next step
void previousStep()                          // Go to previous step
Future<void> markAppAsOpened()               // Mark app as opened (not first time)
Future<void> completeOnboarding()            // Mark onboarding as completed
Future<void> completeAppTour()               // Mark app tour as viewed
Future<void> markFeatureAsViewed(String name) // Mark feature tutorial as viewed
void reset()                                 // Reset to step 0
```

### OnboardingRepository
```dart
Future<bool> isFirstTimeUser()               // Check if first time
Future<void> markAppAsOpened()               // Mark as opened
Future<bool> isOnboardingCompleted()         // Check if onboarding done
Future<void> markOnboardingAsCompleted()     // Mark as completed
Future<bool> isAppTourViewed()               // Check if tour shown
Future<void> markAppTourAsViewed()           // Mark tour as viewed
Future<List<String>> getViewedFeatures()     // Get features user saw
Future<void> markFeatureAsViewed(String name) // Mark feature as viewed
```

---

## Step Properties

Every OnboardingStep has:
```dart
String id                           // Unique identifier
String title                        // Step title
String description                  // Step description
String icon                         // Icon name
String colorHex                     // Color code (#RRGGBB)
String? imageAsset                  // Optional image/illustration
String ctaText                      // Button text ("Next", "Done", etc.)
bool isLastStep                     // Is this the final step?
int? autoAdvanceDuration            // Auto-advance after N seconds (optional)
Map<String, dynamic> metadata       // Additional data for step
```

---

## UI Screens

### OnboardingScreen
- PageView-based carousel
- Smooth transitions between steps
- Progress indicator dots
- Back/Next buttons
- Auto-closes on completion

```dart
const OnboardingScreen()
```

### AppTourScreen
- 5-step feature tour
- Skip button
- Progress indicators
- Navigation buttons

```dart
const AppTourScreen(
  initialStep: 0, // Optional: start at specific step
)
```

### FeatureTutorialScreen
- Feature-specific tutorial
- AppBar with title
- Close button
- Progress indicators

```dart
FeatureTutorialScreen(
  featureName: 'wealth_actions',
  onComplete: () {
    // Called when tutorial completes
    Navigator.pop(context);
  },
)
```

---

## Icon Names Available

```
security, lightbulb_fill, chart_line_uptrend, lock_fill,
dashboard, credit_card, trending_up, analytics,
person_add, account_balance, flag_fill, check_circle,
shopping_cart, percent, pie_chart, balance, star_fill, info
```

---

## Color Hex Codes

```
#6750A4  Purple
#FFC107  Amber
#4CAF50  Green
#2196F3  Blue
#FF9800  Orange
#9C27B0  Deep Purple
#F44336  Red
#00BCD4  Cyan
```

---

## State Management Overview

```
┌─────────────────────────────────────────────┐
│         Riverpod Providers                  │
├─────────────────────────────────────────────┤
│  firstTimeUserProvider                      │
│  onboardingStepsProvider(flowType)          │
│  featureTutorialStepsProvider(featureName)  │
│  onboardingProgressProvider                 │
│  isOnboardingNeededProvider                 │
│  shouldShowAppTourProvider                  │
└─────────────────────────────────────────────┘
             ↓
┌─────────────────────────────────────────────┐
│     StateNotifiers (manage state)           │
├─────────────────────────────────────────────┤
│  FirstTimeUserNotifier                      │
│  OnboardingStepsNotifier                    │
│  FeatureTutorialStepsNotifier               │
│  OnboardingProgressNotifier                 │
└─────────────────────────────────────────────┘
             ↓
┌─────────────────────────────────────────────┐
│    OnboardingRepository                     │
├─────────────────────────────────────────────┤
│  Uses:                                      │
│  - UserPreferencesService (storage)         │
│  - OnboardingLocalDataSource (steps)        │
└─────────────────────────────────────────────┘
```

---

## Example: Complete Flow

```dart
class SplashScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingNeeded = ref.watch(isOnboardingNeededProvider);

    return onboardingNeeded.when(
      loading: () => Center(child: CircularProgressIndicator()),
      error: (e, st) => HomeScreen(), // Fail-open
      data: (needed) {
        if (needed) {
          // Show onboarding
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go(OnboardingRoutes.onboarding);
          });
        } else {
          // Go home
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/home');
          });
        }
        return Scaffold(body: Container());
      },
    );
  }
}
```

---

## Example: Show Feature Tutorial

```dart
class WealthActionsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showTutorial = ref.watch(
      FutureProvider((_) async {
        final viewed = await ref.watch(
          onboardingRepositoryProvider
        ).getViewedFeatures();
        return !viewed.contains('wealth_actions');
      })
    );

    return showTutorial.when(
      data: (shouldShow) {
        if (shouldShow) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FeatureTutorialScreen(
                  featureName: 'wealth_actions',
                ),
              ),
            );
          });
        }
        return ActualContent();
      },
      loading: () => LoadingWidget(),
      error: (e, st) => ActualContent(), // Skip tutorial on error
    );
  }
}
```

---

## File Locations

```
Domain:
  /lib/features/onboarding/domain/entities/onboarding_step.dart
  /lib/features/onboarding/domain/repositories/onboarding_repository.dart
  /lib/features/onboarding/domain/usecases/onboarding_usecases.dart

Data:
  /lib/features/onboarding/data/models/onboarding_step_model.dart
  /lib/features/onboarding/data/datasources/onboarding_local_datasource.dart
  /lib/features/onboarding/data/repositories/onboarding_repository_impl.dart

Presentation:
  /lib/features/onboarding/presentation/providers/onboarding_providers.dart
  /lib/features/onboarding/presentation/screens/onboarding_screen.dart
  /lib/features/onboarding/presentation/screens/app_tour_screen.dart
  /lib/features/onboarding/presentation/screens/feature_tutorial_screen.dart

Storage:
  /lib/core/storage/user_preferences_service.dart

Router:
  /lib/app/router/app_router.dart (updated)

Docs:
  /docs/onboarding/ONBOARDING_FEATURE_GUIDE.md
```

---

## Testing Onboarding

### Reset Onboarding (for testing)
```dart
// In any consumer widget
final useCase = ref.watch(resetOnboardingProvider);
await useCase();
// App will show onboarding again on next launch
```

### Check Current Status
```dart
final preferences = ref.watch(userPreferencesServiceProvider);

final isFirst = await preferences.isFirstTimeUser();
final onboardingDone = await preferences.isOnboardingCompleted();
final tourViewed = await preferences.isAppTourViewed();
final viewedFeatures = await preferences.getViewedFeatures();

print('First time: $isFirst');
print('Onboarding done: $onboardingDone');
print('Tour viewed: $tourViewed');
print('Viewed features: $viewedFeatures');
```

---

## Common Patterns

### Pattern 1: Auto-show Onboarding on App Launch
```dart
// In main or app root
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final preferences = SecureUserPreferencesService();
  final isFirst = await preferences.isFirstTimeUser();
  
  final initialRoute = isFirst 
    ? OnboardingRoutes.onboarding 
    : MainRoutes.home;
  
  runApp(MyApp(initialRoute: initialRoute));
}
```

### Pattern 2: Show Feature Tutorial on First Visit
```dart
class FeatureScreen extends ConsumerWidget {
  final String featureName;
  
  const FeatureScreen({required this.featureName});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(onboardingRepositoryProvider, (prev, next) async {
      final viewed = await next.getViewedFeatures();
      if (!viewed.contains(featureName)) {
        showTutorialDialog(context);
      }
    });
    
    return YourFeatureContent();
  }
}
```

### Pattern 3: Track Engagement
```dart
// After user completes onboarding
final notifier = ref.read(onboardingProgressProvider.notifier);
await notifier.completeOnboarding();

// Later, check which features they explored
final viewedFeatures = await repository.getViewedFeatures();
analytics.trackEvent('onboarding_complete', {
  'viewed_features': viewedFeatures.length,
});
```

---

## Next Steps

1. ✅ Integrate into app launch logic
2. ✅ Show onboarding for first-time users
3. ✅ Show app tour for returning users
4. ✅ Add feature tutorials to specific screens
5. ⏳ Track analytics for onboarding completion
6. ⏳ Customize steps based on user preferences
7. ⏳ Add localization (multi-language)
8. ⏳ Unit & widget tests

**Ready to go!** 🚀
