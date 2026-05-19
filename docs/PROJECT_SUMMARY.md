# WealthVault Guardian — Project Summary

A production-grade Flutter fintech application for secure wealth management, digital banking, and financial intelligence. Built with Clean Architecture, Riverpod state management, and institutional-grade security.

**Package name:** `WealthVault`  
**Status:** Core platform complete | 30+ screens | Mock data layer | Ready for API integration

---

## What Has Been Built

### Foundation Infrastructure 
- **pubspec.yaml** — 40+ dependencies configured
- **Theme System** — Material 3 light/dark mode (`app_theme.dart`)
- **Routing** — GoRouter with 40+ routes, ShellRoute for persistent navigation
- **Dependency Injection** — 40+ Riverpod providers (`providers.dart`)
- **Domain Models** — 60+ Freezed classes with JSON serialization (`domain_models.dart`)
- **Repository Layer** — 20 abstract interfaces + full mock implementations
- **Error Handling** — 10 Failure types with `Either<L, R>` pattern
- **Widget Library** — 7 widget files (buttons, cards, dialogs, form fields, loaders, badges)
- **App Lock** — MPIN-based lock on app pause/resume/cold start
- **Session Management** — Token-based session with last route persistence
- **Multi-language** — EN/HI locale support via `LanguageNotifier`

### Auth Module (10 screens)
| Screen | Route |
|--------|-------|
| SplashScreen | `/splash` |
| LoginScreen | `/login` |
| OtpVerificationScreen | `/otp-verification` |
| MpinSetupScreen | `/mpin-setup` |
| BiometricSetupScreen | `/biometric-setup` |
| BiometricLoginScreen | `/biometric-login` |
| DeviceVerificationScreen | `/device-verification` |
| ForgotPasswordScreen | `/forgot-password` |
| ForgotUsernameScreen | `/forgot-username` |
| CaptchaVerificationScreen | `/captcha-verification` |

### Onboarding Module (3 screens, full clean arch)
| Screen | Route |
|--------|-------|
| OnboardingScreen | `/onboarding` |
| AppTourScreen | `/app-tour` |
| FeatureTutorialScreen | `/feature-tutorial?feature=` |

### Main Interface 
| Screen | Route |
|--------|-------|
| DashboardScreen | `/home` |
| InsightsScreen | `/insights` |

### Main Functionality 
| Screen | Route |
|--------|-------|
| AccountsScreen | `/accounts` |
| TransferMoneyScreen | `/accounts/transactions` |
| CardsScreen | `/accounts/cards` |
| DepositsScreen | `/accounts/deposits` |

### Habits & Trends (full clean arch)
| Screen | Route |
|--------|-------|
| HabitsDashboardScreen | `/habits` |
| SpendingTrendsScreen | `/habits/spending` |
| SavingsTrendsScreen | `/habits/savings` |
| PortfolioTrendsScreen | `/habits/portfolio` |

### Wealth Management 
| Screen | Route |
|--------|-------|
| MarketOverviewScreen | `/markets` |
| StocksScreenNew | `/markets/stocks` |
| PortfolioScreen | `/portfolio` |
| GoalsListScreen | `/goals` |

### Wealth Actions (full clean arch)
| Screen | Route |
|--------|-------|
| WealthActionsScreen | `/wealth-actions` |
| ActivitiesListScreen | `/wealth-actions/activities` |

### Profile & Settings 
| Screen | Route |
|--------|-------|
| ProfileScreen | `/profile` |
| SecurityCenterScreen | `/security` |
| SettingsScreen | `/settings` |
| SupportScreen | `/support` |
| NotificationsScreen | `/notifications` |

### AI Assistant 
| Screen | Route |
|--------|-------|
| AgenticScreen | `/agentic` |
| RagScreen | `/rag` |
| ChatScreen | `/insights/assistant` |

---

## Architecture

### Clean Architecture Layers

```
┌─────────────────────────────────────┐
│     Presentation Layer              │
│  Screens (ConsumerWidget)           │
│  Providers (Riverpod)               │
│  Widgets                            │
└────────────────┬────────────────────┘
                 │
┌────────────────▼────────────────────┐
│       Domain Layer                  │
│  Entities / Freezed Models          │
│  Repository Interfaces              │
│  Use Cases (where applicable)       │
└────────────────┬────────────────────┘
                 │
┌────────────────▼────────────────────┐
│       Data Layer                    │
│  Mock Repositories (current)        │
│  Data Sources (ready for real API)  │
│  Models (Freezed + JSON)            │
└────────────────┬────────────────────┘
                 │
┌────────────────▼────────────────────┐
│       Core / Infrastructure         │
│  HTTP Client (Dio)                  │
│  Secure Storage                     │
│  Session Manager                    │
│  App Lock Service                   │
│  Error Types                        │
└─────────────────────────────────────┘
```

### Key Patterns

**Error Handling — Either<L, R>**
```dart
final result = await repository.operation();
result.fold(
  (failure) => handleError(failure),
  (data)    => handleSuccess(data),
);
```

**Async State — AsyncValue**
```dart
final dataAsync = ref.watch(someProvider);
dataAsync.when(
  loading: () => const LoadingWidget(),
  error:   (err, _) => ErrorMessageWidget(message: err.toString(), onRetry: () => ref.refresh(someProvider)),
  data:    (data) => YourWidget(data),
);
```

**Risk Assessment**
```dart
switch (assessment.riskLevel) {
  case 'LOW':      proceed();
  case 'MEDIUM':   showSmartPause();       // 30-second countdown
  case 'HIGH':     requestVerification();  // OTP / MPIN / Biometric
  case 'CRITICAL': blockTransaction();     // Escalate to support
}
```

---

## Project Structure

```
lib/
├── main.dart                          # Entry point, ProviderContainer, app lock init
├── app/
│   ├── di/
│   │   └── providers.dart             # All 40+ Riverpod providers
│   ├── router/
│   │   ├── app_router.dart            # GoRouter config + redirect logic
│   │   └── app_constants.dart         # All route path constants (grouped by module)
│   ├── navigation/
│   │   ├── main_shell.dart            # ShellRoute wrapper
│   │   ├── widgets/bottom_nav.dart    # Persistent bottom navigation
│   │   └── widgets/app_drawer.dart    # Side drawer
│   └── theme/
│       └── app_theme.dart             # Material 3 light + dark themes
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── design_system.dart
│   │   ├── enhanced_design_system.dart
│   │   └── ui_constants.dart
│   ├── errors/
│   │   └── failures.dart              # 10 Failure types + AppException
│   ├── network/
│   │   └── http_client.dart           # Dio wrapper with interceptors
│   ├── security/
│   │   ├── app_lock_service.dart      # MPIN lock (cold start + lifecycle)
│   │   ├── biometric_service.dart     # Fingerprint / Face ID
│   │   ├── lock_screen.dart           # Lock overlay widget
│   │   ├── set_pin_screen.dart        # PIN setup screen
│   │   └── sim_service.dart           # SIM binding service
│   ├── storage/
│   │   ├── secure_storage_service.dart
│   │   ├── session_manager.dart       # Token + last route persistence
│   │   └── user_preferences_service.dart
│   ├── utils/
│   │   ├── animation_utils.dart
│   │   ├── extensions.dart
│   │   ├── logger.dart
│   │   ├── responsive_layout.dart
│   │   ├── result.dart
│   │   ├── ui_utils.dart
│   │   └── validator.dart
│   └── widgets/
│       ├── app_badges.dart
│       ├── app_buttons.dart
│       ├── app_cards.dart
│       ├── app_dialogs.dart
│       ├── app_form_fields.dart
│       ├── app_loaders.dart
│       └── common_widgets.dart
├── shared/
│   ├── models/
│   │   ├── domain_models.dart         # 60+ Freezed models
│   │   ├── domain_models.freezed.dart # Generated
│   │   ├── domain_models.g.dart       # Generated
│   │   └── transaction_model.dart
│   ├── repositories/
│   │   └── repository_interfaces.dart # 20 abstract repository contracts
│   └── mock_repositories/
│       └── mock_repositories.dart     # 100% mocked implementations
└── features/
    ├── auth/
    │   ├── data/                      # datasources, models, repository impl
    │   ├── domain/                    # entities, repository interface
    │   ├── presentation/providers/
    │   │   └── auth_provider.dart
    │   └── screens/
    │       └── auth_screens.dart      # 10 auth screens
    ├── main_interface/
    │   ├── dashboard/
    │   │   └── dashboard_screen.dart
    │   └── insights/
    │       └── insights_screens.dart
    ├── main_functionality/
    │   ├── accounts/
    │   │   ├── data/ domain/ presentation/
    │   │   └── screens/accounts_screen.dart
    │   ├── transactions/
    │   │   ├── data/ domain/ presentation/
    │   │   └── screens/transfer_money_screen.dart
    │   ├── cards/
    │   │   └── cards_screen.dart
    │   ├── deposits/
    │   │   └── deposits_screens.dart
    │   ├── payments/
    │   │   └── data/ domain/ presentation/  (data layer only)
    │   └── habits_trends/             # Full clean architecture
    │       ├── data/ domain/
    │       └── presentation/
    │           ├── providers/
    │           ├── screens/           # habits, spending, savings, portfolio trends
    │           └── widgets/
    ├── wealth_management/
    │   ├── markets/
    │   │   └── markets_screens.dart
    │   ├── stocks/
    │   │   └── stocks_screen_new.dart
    │   ├── portfolio/
    │   │   └── portfolio_screens.dart
    │   ├── goals/
    │   │   └── goals_screens.dart
    │   └── wealth_actions/            # Full clean architecture
    │       ├── data/ domain/
    │       └── presentation/
    │           ├── providers/
    │           ├── screens/           # wealth_actions, activities_list
    │           └── widgets/
    ├── profile_settings/
    │   ├── profile/profile_screens.dart
    │   ├── security/security_center_screen.dart
    │   ├── settings/settings_screen.dart
    │   └── support/support_screen.dart
    ├── user_engagement/
    │   ├── notifications/notifications_screen.dart
    │   └── onboarding/                # Full clean architecture
    │       ├── data/ domain/
    │       └── presentation/
    │           ├── providers/
    │           └── screens/           # onboarding, app_tour, feature_tutorial
    └── assistant/
        └── assistant_screens.dart     # AgenticScreen, RagScreen, ChatScreen
```

---

## Repository Interfaces (20 total)

| Repository | Key Operations |
|------------|---------------|
| `AuthRepository` | login, verifyOtp, setupMpin, verifyMpin, biometric, logout |
| `AccountsRepository` | getAllAccounts, getNetWorth, linkAccount, getStatements |
| `TransactionsRepository` | getHistory, performTransfer, checkRiskForTransfer, beneficiaries |
| `CardsRepository` | getAllCards, block/unblock, toggles (intl/ATM/POS/ecom), setLimits |
| `DepositsRepository` | getAllDeposits, createFD, createRD, closeDeposit, calculateMaturity |
| `PortfolioRepository` | getPortfolio, getHoldings, getSipPlans, createSip, rebalanceRisk |
| `GoalsRepository` | getAllGoals, createGoal, updateGoal, getWhatIfSimulation |
| `InsightsRepository` | getInsights, getRecommendations, getSpendingAnalysis |
| `MarketsRepository` | getMarketSnapshot, getTrends, getTrendsByCategory |
| `StockRepository` | getStockAnalysis, searchStocks, watchlist CRUD |
| `AssetsRepository` | assets CRUD, liabilities CRUD |
| `TaxRepository` | getTaxSummary, getTaxSavingOpportunities, downloadTaxReport |
| `SecurityRepository` | getSecurityScore, getSecurityEvents, trustedDevices, assessRisk, getFraudAlerts |
| `NotificationsRepository` | getNotifications, markAsRead, updatePreferences |
| `ProfileRepository` | getUserProfile, updateProfile, changePassword, changeMpin |
| `SupportRepository` | getTickets, createTicket, updateTicket, closeTicket |
| `AssistantRepository` | sendMessage, getConversation, createNewSession |
| `CorporateRepository` | getProfile, getCashFlowSummary, teamMembers CRUD |
| `OnboardingRepository` | isOnboardingCompleted, markCompleted (used in router redirect) |
| `SimBindingService` | SIM binding and verification |

---

## Riverpod Providers (40+)

**Core Services**
- `httpClientProvider`, `secureStorageProvider`, `flutterSecureStorageProvider`
- `sharedPreferencesProvider`, `sessionManagerProvider`
- `biometricServiceProvider`, `appLockServiceProvider`, `appLockedProvider`
- `simServiceProvider`, `simBindingServiceProvider`

**Repository Providers** (one per repository above)

**Data Providers**
- `currentUserProvider`, `accountsProvider`, `netWorthProvider`
- `transactionsProvider`, `cardsProvider`, `depositsProvider`
- `portfolioProvider`, `goalsProvider`, `insightsProvider`
- `recommendationsProvider`, `marketSnapshotProvider`
- `securityScoreProvider`, `beneficiariesProvider`
- `trustedDevicesProvider`, `securityEventsProvider`
- `notificationsProvider`, `userProfileProvider`
- `spendingAnalysisProvider`, `taxSummaryProvider`

**State Providers**
- `authStateProvider` (AsyncNotifier)
- `themeProvider` (StateNotifier → ThemeMode)
- `languageProvider` (StateNotifier → Locale)
- `watchlistProvider` (StateNotifier → Set<String>)

---

## Failure Types (10)

| Type | Code |
|------|------|
| `NetworkFailure` | `NETWORK_ERROR` |
| `AuthenticationFailure` | `AUTH_ERROR` |
| `AuthorizationFailure` | `AUTHZ_ERROR` |
| `ServerFailure` | `SERVER_ERROR` |
| `RiskBlockedFailure` | `RISK_BLOCKED` |
| `VerificationRequiredFailure` | `VERIFICATION_REQUIRED` |
| `CacheFailure` | `CACHE_ERROR` |
| `ValidationFailure` | `VALIDATION_ERROR` |
| `DeviceFailure` | `DEVICE_ERROR` |
| `UnknownFailure` | `UNKNOWN_ERROR` |

---

## Navigation Flow

```
Cold Start
    │
    ├─ No session ──→ /login → /otp-verification → /mpin-setup → /biometric-setup
    │                                                                    │
    └─ Valid session ─────────────────────────────────────────────────── ┘
                                                                         │
                                                              Onboarding not done?
                                                                    │
                                                              /onboarding → /app-tour
                                                                    │
                                                              MainShell (/home)
                                                         ┌──────────┴──────────┐
                                                    BottomNav              AppDrawer
                                              /home /accounts          /security /habits
                                              /markets /insights       /portfolio /goals
                                              /profile                 /settings /support
```

**App Lock:** Triggers `LockScreen` overlay on `AppLifecycleState.paused` and on cold start if MPIN is set. Unlock via MPIN or biometric.

---

## Route Constants (by module)

| Class | Routes |
|-------|--------|
| `AuthRoutes` | splash, login, otpVerification, mpinSetup, biometricSetup, biometricLogin, deviceVerification, forgotPassword, forgotUsername, captchaVerification |
| `OnboardingRoutes` | onboarding, appTour, featureTutorial |
| `MainRoutes` | home, accounts, markets, insights, profile |
| `SecurityRoutes` | securityCenter |
| `HabitsTrendsRoutes` | habits, spendingTrends, savingsTrends, portfolioTrends |
| `WealthActionsRoutes` | wealthActions, actionDetail, activities, activityWizard |
| `PortfolioRoutes` | portfolio, holdings, sips |
| `GoalsRoutes` | goals, createGoal |
| `SupportRoutes` | support, tickets |
| `SettingsRoutes` | settings, preferences |
| `NotificationsRoutes` | notifications |
| `AIRoutes` | agentic, rag |

---

## Security Features

- MPIN-based app lock (cold start + lifecycle pause/resume)
- Biometric authentication (fingerprint / Face ID via `local_auth`)
- SIM binding service for device trust
- Risk assessment on all transfers (LOW / MEDIUM / HIGH / CRITICAL)
- SmartPause dialog for MEDIUM risk (30-second countdown)
- Step-up verification for HIGH risk (OTP / MPIN / Biometric)
- Transaction blocking + escalation for CRITICAL risk
- Trusted device registry
- Security event audit trail
- Fraud alert system
- Encrypted credential storage (`flutter_secure_storage`)
- Session management with token validation

---

## Development Statistics

| Metric | Value |
|--------|-------|
| Screens | 30+ |
| Routes | 40+ |
| Riverpod Providers | 40+ |
| Repository Interfaces | 20 |
| Domain Models (Freezed) | 60+ |
| Failure Types | 10 |
| Core Widget Files | 7 |
| Feature Modules | 15+ |
| Modules with Full Clean Arch | 4 (habits_trends, wealth_actions, onboarding, auth) |

---

## How to Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

**Demo credentials**
- Phone: `9876543210` | Password: `demo123`
- OTP: any 6 digits
- MPIN: any 4–6 digits

---

## Replacing Mock Data with Real API

All repositories are injected via `providers.dart`. To switch to real implementations:

```dart
// providers.dart — swap one line per repository
final accountsRepositoryProvider = Provider<AccountsRepository>((ref) {
  // return MockAccountsRepository();          // current
  return AccountsRepositoryImpl(ref.watch(httpClientProvider));  // real
});
```

Each feature's `data/repositories/` folder already has the impl file scaffolded for this.

---

## Pending / Planned

- Real API integration (swap mock repos)
- Push notifications (Firebase Messaging wired, handlers pending)
- Firebase Analytics + Crashlytics
- Tax module screens
- Corporate module screens
- Advanced portfolio rebalancing screens
- Performance optimization + caching strategy
- Security hardening (certificate pinning, root detection)

---

*Last updated: reflects current codebase state*
