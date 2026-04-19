# SecureWealth Guardian - Production-Grade Flutter Fintech App

## Architecture Overview

### Project Structure

```
lib/
├── app/
│   ├── di/
│   │   └── providers.dart          # Riverpod dependency injection
│   ├── router/
│   │   ├── app_router.dart         # GoRouter configuration
│   │   └── app_routes.dart         # Route constants
│   └── theme/
│       └── app_theme.dart          # Material3 themes (light/dark)
├── core/
│   ├── constants/
│   │   └── app_constants.dart      # App-wide constants
│   ├── errors/
│   │   └── failures.dart           # Error/Failure types
│   ├── network/
│   │   └── http_client.dart        # Dio HTTP client
│   ├── storage/
│   │   └── secure_storage_service.dart  # Secure storage
│   ├── security/
│   │   └── (device_trust, encryption, audit_logging)
│   ├── utils/
│   │   └── (validators, extensions, helpers)
│   └── widgets/
│       └── (reusable base widgets)
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── controllers/
│   │       ├── pages/ or screens/
│   │       ├── providers/
│   │       └── widgets/
│   ├── dashboard/
│   ├── accounts/
│   ├── transactions/
│   ├── cards/
│   ├── deposits/
│   ├── portfolio/
│   ├── goals/
│   ├── insights/
│   ├── markets/
│   ├── stocks/
│   ├── assets/
│   ├── tax/
│   ├── security_center/
│   ├── assistant/
│   ├── notifications/
│   ├── profile/
│   ├── support/
│   └── corporate/
├── shared/
│   ├── models/
│   │   └── domain_models.dart      # Freezed domain models
│   ├── repositories/
│   │   └── repository_interfaces.dart
│   ├── mock_repositories/
│   │   └── mock_repositories.dart  # Mock implementations
│   ├── services/
│   │   └── (business logic services)
│   └── widgets/
│       └── (shared UI components)
└── main.dart
```

### Clean Architecture Layers

#### 1. **Presentation Layer**
- **Screens/Pages**: Full-page widgets (Dashboard, Accounts, Transactions)
- **Widgets**: Reusable UI components (cards, buttons, charts)
- **Controllers/Providers**: Riverpod state management

#### 2. **Domain Layer**
- **Entities**: Core business objects (User, Account, Transaction)
- **UseCases**: Business logic operations
- **Repositories** (Abstract): Define contracts for data operations

#### 3. **Data Layer**
- **Models**: DTOs with JSON serialization
- **DataSources**: Remote (API) and local (cache) data sources
- **Repositories** (Concrete): Implement repository interfaces

#### 4. **Core Layer**
- **Network**: HTTP client, interceptors
- **Storage**: Secure local persistence
- **Security**: Device trust, encryption, audit logs
- **Constants**: App configuration
- **Errors**: Failure types and exception handling

---

## Key Features & Implementation Guide

### 1. Authentication Module

**Flow**:
```
Splash → Login (Phone/Username) → MPIN/Password → OTP Verification → 
Device Verification → Biometric Setup → Dashboard
```

**Files to Create**:
- `features/auth/presentation/screens/login_screen.dart`
- `features/auth/presentation/screens/otp_screen.dart`
- `features/auth/presentation/screens/mpin_setup_screen.dart`
- `features/auth/presentation/providers/auth_provider.dart`
- `features/auth/presentation/widgets/login_form_widget.dart`

**Key Providers**:
```dart
// Already defined in lib/app/di/providers.dart
final authStateProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>();
final currentUserProvider = FutureProvider<User?>();
```

### 2. Dashboard Module

**Components**:
- Profile summary card
- Net worth widget
- Account balance tiles
- Recent transactions list
- Market snapshot cards
- AI recommendations carousel
- Quick action buttons

**Implementation**:
```dart
// features/dashboard/presentation/screens/dashboard_screen.dart
class DashboardScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final accounts = ref.watch(accountsProvider);
    final netWorth = ref.watch(netWorthProvider);
    final market = ref.watch(marketSnapshotProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: user.when(
        loading: () => LoadingWidget(),
        error: (err, stack) => ErrorWidget(error: err),
        data: (user) => SingleChildScrollView(
          child: Column(
            children: [
              // Profile summary
              ProfileSummaryCard(user: user),
              // Net worth
              NetWorthCard(netWorth: netWorth),
              // Accounts
              AccountsSummaryWidget(accounts: accounts),
              // Market snapshot
              MarketSnapshotWidget(market: market),
              // Recent transactions
              RecentTransactionsWidget(),
              // AI Recommendations
              RecommendationsCarousel(),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 3. Risk Assessment & Wealth Protection Layer

**Critical Component**: Before any sensitive action (transfer, card changes, etc.), trigger risk assessment:

```dart
// Core risk checking function
Future<RiskAssessment> checkTransactionRisk(
  TransactionDetails transactionDetails,
  UserContext userContext,
) async {
  // Signals to consider:
  // - Device trust status
  // - Login-to-action velocity
  // - Transaction amount anomaly
  // - OTP retry count
  // - First-time action type
  // - SIM mismatch detection
  // - Behavioral patterns
  
  double riskScore = calculateRiskScore({
    'amountAnomaly': calculateAmountAnomaly(amount, historicalData),
    'deviceTrust': getDeviceTrustScore(deviceId),
    'velocityRisk': getSessionVelocity(userId, timeWindow),
    'beneficiaryNoveltly': isNewBeneficiary(beneficiary),
    'otpRetries': getFailedOtpAttempts(userId),
  });
  
  return RiskAssessment(
    riskScore: riskScore,
    riskLevel: riskScore < 0.3 ? 'LOW' : 
              riskScore < 0.6 ? 'MEDIUM' : 
              riskScore < 0.8 ? 'HIGH' : 'CRITICAL',
    recommendedAction: determineAction(riskScore),
    riskFactors: [...],
    humanReadableReason: generateExplanation(riskFactors),
  );
}
```

**Risk Decision UX**:
- **LOW**: Allow immediately, log action
- **MEDIUM**: Show warning, smart 30-second pause, user can retry
- **HIGH**: Step-up verification (OTP/MPIN/biometric), then allow
- **CRITICAL**: Block action, alert support, escalate

### 4. Transactions with Risk Flow

**Implementation**:
```dart
// features/transactions/presentation/screens/transfer_screen.dart
class TransferMoneyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transRepo = ref.watch(transactionsRepositoryProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Transfer Money')),
      body: Form(
        child: Column(
          children: [
            // Source account selector
            AccountSelector(),
            // Beneficiary selector
            BeneficiarySelector(),
            // Amount input
            AmountInput(),
            // Risk check button
            ElevatedButton(
              onPressed: () async {
                final fromAccount = getSelectedAccount();
                final toAccount = getSelectedBeneficiary();
                final amount = getEnteredAmount();
                
                // Trigger risk assessment
                final riskResult = await transRepo.checkRiskForTransfer(
                  fromAccount.id,
                  toAccount.id,
                  amount,
                );
                
                riskResult.fold(
                  (failure) => showErrorDialog(failure.message),
                  (risk) {
                    if (risk.riskLevel == 'LOW') {
                      // Proceed directly
                      performTransfer();
                    } else if (risk.riskLevel == 'MEDIUM') {
                      // Show warning with smart pause
                      showRiskWarningDialog(risk);
                    } else if (risk.riskLevel == 'HIGH') {
                      // Step-up verification
                      navigateToVerification(risk);
                    } else {
                      // Block and escalate
                      showBlockedDialog(risk);
                    }
                  },
                );
              },
              child: Text('Continue Transfer'),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 5. Multi-Bank Account Aggregation

```dart
// features/accounts/presentation/screens/accounts_screen.dart
class AccountsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(accountsProvider);
    final linkedInstitutions = ref.watch(linkedInstitutionsProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('My Accounts')),
      body: accountsAsync.when(
        loading: () => LoadingWidget(),
        error: (err, stack) => ErrorWidget(error: err),
        data: (accounts) => ListView(
          children: [
            // Institutions tabs/filters
            LinkedInstitutionsFilter(institutions: linkedInstitutions),
            // Accounts list grouped by bank
            ...accounts.map((account) => AccountCard(account: account)),
            // Add account button
            AddAccountButton(),
          ],
        ),
      ),
    );
  }
}

// Account card for detailed view
class AccountCard extends StatelessWidget {
  final BankAccount account;
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => GoRouter.of(context).push(
        '${AppRoutes.accountDetails}/${account.id}',
      ),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(account.bankName, style: Theme.of(context).textTheme.titleMedium),
                      Text(account.accountType, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                  Image.network(account.bankIconUrl, width: 48, height: 48),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Available Balance'),
                      Text(
                        '₹ ${account.availableBalance.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Account Number'),
                      Text(account.accountNumber),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 6. Stock Market Analyzer

```dart
// features/stocks/presentation/screens/stock_analyzer_screen.dart
class StockAnalyzerScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stockRepository = ref.watch(stockRepositoryProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final selectedStock = ref.watch(selectedStockProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Stock Analyzer')),
      body: Column(
        children: [
          // Stock search
          StockSearchBar(
            onSearch: (query) {
              ref.read(searchQueryProvider.notifier).state = query;
            },
          ),
          // Stock details if selected
          if (selectedStock != null)
            Expanded(
              child: StockDetailsWidget(stock: selectedStock),
            )
          else
            // Watchlist or search results
            Expanded(
              child: StockSearchResults(query: searchQuery),
            ),
        ],
      ),
    );
  }
}

// Stock details widget showing analysis
class StockDetailsWidget extends StatelessWidget {
  final StockAnalysis stock;
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Stock header
          StockHeaderCard(stock: stock),
          // Price chart
          StockChart(priceHistory: stock.priceHistory),
          // Technical indicators
          TechnicalIndicators(stock: stock),
          // Sentiment analysis
          SentimentCard(stock: stock),
          // AI Recommendation
          RecommendationCard(stock: stock),
          // "Fit for your profile"
          ProfileFitCard(stock: stock),
          // Watchlist button
          WatchlistButton(symbol: stock.symbol),
        ],
      ),
    );
  }
}
```

### 7. AI Insights & Recommendations

```dart
// features/insights/presentation/screens/insights_screen.dart
class InsightsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insightsAsync = ref.watch(insightsProvider);
    final recommendationsAsync = ref.watch(recommendationsProvider);
    final spendingAnalysis = ref.watch(spendingAnalysisProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Wealth Twin Insights')),
      body: insightsAsync.when(
        loading: () => LoadingWidget(),
        error: (err, stack) => ErrorWidget(error: err),
        data: (insights) => ListView(
          children: [
            // Spending analysis
            SpendingAnalysisCard(analysis: spendingAnalysis),
            // AI Recommendations
            ...recommendations.map((rec) => RecommendationCard(
              recommendation: rec,
              onViewDetails: () => showRecommendationDetails(rec),
            )),
            // Goal progress
            GoalProgressWidget(),
            // Tax-saving opportunities
            TaxSavingsWidget(),
            // Emergency fund status
            EmergencyFundWidget(),
          ],
        ),
      ),
    );
  }
}

// Recommendation card with explainability
class RecommendationCard extends StatelessWidget {
  final Recommendation recommendation;
  final VoidCallback onViewDetails;
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recommendation.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBox(height: 8),
                      Text(
                        recommendation.summary,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                // Confidence badge
                ConfidenceBadge(confidence: recommendation.confidence),
              ],
            ),
            SizedBox(height: 12),
            // Expected benefit
            BenefitRow(
              label: 'Expected Benefit',
              value: recommendation.expectedBenefit,
            ),
            // Risk disclosure
            RiskRow(
              label: 'Associated Risk',
              value: recommendation.associatedRisk,
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Why this recommendation button
                TextButton.icon(
                  icon: Icon(Icons.info_outline),
                  label: Text('Why?'),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (_) => ExplanationSheet(
                        explanation: recommendation.detailedExplanation,
                      ),
                    );
                  },
                ),
                // Take action button
                ElevatedButton(
                  onPressed: onViewDetails,
                  child: Text(recommendation.actionCta),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

### 8. Security Center

```dart
// features/security_center/presentation/screens/security_center_screen.dart
class SecurityCenterScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final securityScore = ref.watch(securityScoreProvider);
    final trustedDevices = ref.watch(trustedDevicesProvider);
    final securityEvents = ref.watch(securityEventsProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Security Center')),
      body: ListView(
        children: [
          // Security score
          SecurityScoreCard(score: securityScore),
          // Trusted devices
          TrustedDevicesSection(devices: trustedDevices),
          // Recent security events
          SecurityEventsSection(events: securityEvents),
          // Access management
          AccessManagementSection(),
          // Device binding status
          DeviceBindingSection(),
          // SIM binding status
          SimBindingSection(),
          // Password/MPIN expiry
          PasswordExpirySection(),
          // Fraud education
          FraudEducationSection(),
        ],
      ),
    );
  }
}
```

### 9. Corporate/MSME Features

```dart
// features/corporate/presentation/screens/corporate_dashboard_screen.dart
class CorporateDashboardScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final corporateProfile = ref.watch(corporateProfileProvider);
    final cashFlow = ref.watch(cashFlowSummaryProvider);
    final teamMembers = ref.watch(teamMembersProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('Business Dashboard')),
      body: ListView(
        children: [
          // Cash flow summary
          CashFlowCard(cashFlow: cashFlow),
          // Multi-account view
          MultiAccountDashboard(),
          // Liquidity insights
          LiquidityInsightsCard(),
          // Treasury suggestions
          TreasurySuggestionsCard(),
          // Team management
          TeamManagementCard(members: teamMembers),
          // Permission roles (view vs transaction rights)
          RolePermissionsCard(),
        ],
      ),
    );
  }
}
```

---

## State Management with Riverpod

### Provider Patterns Used

1. **AsyncValue Providers**: For data fetching with loading/error/success states
2. **StateNotifier Providers**: For complex state management (auth, user preferences)
3. **Provider Families**: For parameterized data fetching
4. **Consumer Widgets**: For rebuilding on provider changes

### Example: Transaction History with Filtering

```dart
// Filter state
final transactionFilterProvider = StateProvider((ref) => TransactionFilter());

// Filtered transactions
final filteredTransactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  final filter = ref.watch(transactionFilterProvider);
  final repository = ref.watch(transactionsRepositoryProvider);
  
  return repository.getTransactionHistory(
    accountId: filter.accountId,
    category: filter.category,
    fromDate: filter.fromDate,
    toDate: filter.toDate,
  );
});

// Usage in widget
class TransactionList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(filteredTransactionsProvider);
    
    return transactions.when(
      loading: () => LoadingWidget(),
      error: (err, stack) => ErrorWidget(error: err),
      data: (list) => ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) => TransactionTile(transaction: list[index]),
      ),
    );
  }
}
```

---

## Error Handling & User Feedback

### Failure Types Already Defined

```dart
// In core/errors/failures.dart
- NetworkFailure
- AuthenticationFailure
- AuthorizationFailure
- ServerFailure
- RiskBlockedFailure
- VerificationRequiredFailure
- CacheFailure
- ValidationFailure
- DeviceFailure
- UnknownFailure
```

### Error Display Pattern

```dart
// Generic error widget
class ErrorWidget extends StatelessWidget {
  final dynamic error;
  final VoidCallback? onRetry;
  
  @override
  Widget build(BuildContext context) {
    String message = error.toString();
    
    if (error is RiskBlockedFailure) {
      return RiskBlockedScreen(failure: error);
    } else if (error is VerificationRequiredFailure) {
      return VerificationScreen(failure: error);
    } else if (error is AuthenticationFailure) {
      return NotAuthenticatedScreen();
    }
    
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red),
            SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            SizedBox(height: 16),
            if (onRetry != null)
              ElevatedButton(
                onPressed: onRetry,
                child: Text('Retry'),
              ),
          ],
        ),
      ),
    );
  }
}
```

---

## Implementation Checklist for Remaining Modules

### Must-Have Priority 1 (Core Banking)
- [ ] Complete authentication (all variants)
- [ ] Dashboard with all widgets
- [ ] Accounts with account details
- [ ] Transactions history with search/filters
- [ ] Transfer flow with risk check
- [ ] Cards module with controls
- [ ] Security center

### Priority 2 (Wealth Management)
- [ ] Deposits (FD/RD)
- [ ] Portfolio & holdings
- [ ] Goals & simulations
- [ ] Insights & recommendations
- [ ] Tax optimization

### Priority 3 (Advanced Features)
- [ ] Market intelligence
- [ ] Stock analyzer
- [ ] Asset & liability tracker
- [ ] AI assistant/chat
- [ ] Corporate features

### Priority 4 (Support & Settings)
- [ ] Notifications
- [ ] Profile & settings
- [ ] Support & disputes
- [ ] Compliance screens

---

## Next Steps

1. **Run `flutter pub get`** to install dependencies
2. **Run `flutter pub run build_runner build`** to generate Freezed code
3. **Create feature-specific screens** using the patterns shown above
4. **Wire up repositories** in the DI layer
5. **Test mock data flow** 
6. **Implement real API integration** by replacing mock repositories
7. **Add animations and polish** UI
8. **Security hardening**: root/jailbreak detection, screenshot protection
9. **Push notification setup**: Firebase Cloud Messaging
10. **Analytics**: Firebase Analytics integration

---

## Key Design Patterns

### 1. Result Handling (Either Pattern)
All repository methods return `Either<Failure, T>` for explicit error handling.

### 2. Risk-Based UX
All critical actions pass through risk assessment before processing.

### 3. Explainability
Every AI recommendation includes reasoning, confidence, and disclosure.

### 4. Progressive Disclosure
UI reveals complexity gradually: simple cards → detailed views → advanced analysis.

### 5. Dark Mode Support
All widgets use theme colors from `AppTheme` supporting light/dark modes.

---

## Security Considerations

### Implemented
- Secure storage for tokens/MPIN
- Risk assessment engine
- Device trust registry
- Audit logging hooks
- Failure isolation (no sensitive data in errors)

### To Implement
- Device binding & SIM verification
- Root/jailbreak detection
- Emulator detection
- Screenshot protection
- Data masking before AI calls
- End-to-end encryption for sensitive data
- Biometric re-verification for high-value transactions

---

## Performance Optimization

1. **Image Caching**: Use `cached_network_image` for remote images
2. **Provider Invalidation**: Smart cache invalidation on actions
3. **Lazy Loading**: Pagination for transaction/accounts lists
4. **Animations**: Use `animations` package for smooth transitions
5. **Code Splitting**: Feature-specific models and providers

---

## Testing Strategy

### Unit Tests
- Repository mocking
- Failure handling
- Riverpod provider logic

### Widget Tests
- Screen rendering
- Form validation
- Navigation flows

### Integration Tests
- End-to-end auth flow
- Transfer with risk check
- Data synchronization

---

## Deployment Checklist

- [ ] Remove debug banners
- [ ] Set appropriate API endpoints
- [ ] Configure Firebase
- [ ] Enable code obfuscation
- [ ] Test on real devices
- [ ] Security audit (root detection, data masking, encryption)
- [ ] Performance profiling
- [ ] Submit to PlayStore/AppStore

---

Generated with comprehensive architecture and best practices for production fintech apps.
Last Updated: 2026
