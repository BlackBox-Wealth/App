import 'package:secure_wealth_guardian/features/user_engagement/onboarding/data/models/onboarding_step_model.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/domain/entities/onboarding_step.dart';

/// Local datasource for onboarding data
abstract class OnboardingLocalDataSource {
  /// Get onboarding steps for a specific flow type
  Future<List<OnboardingStepModel>> getOnboardingSteps(String flowType);

  /// Get app tour steps
  Future<List<OnboardingStepModel>> getAppTourSteps();

  /// Get setup guide steps
  Future<List<OnboardingStepModel>> getSetupGuideSteps();

  /// Get feature-specific tutorial steps
  Future<List<OnboardingStepModel>> getFeatureTutorialSteps(String featureName);
}

/// Implementation of local datasource with hardcoded onboarding data
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  /// Simulate network delay
  static const int _networkDelayMs = 300;

  @override
  Future<List<OnboardingStepModel>> getOnboardingSteps(String flowType) async {
    await Future.delayed(const Duration(milliseconds: _networkDelayMs));

    switch (flowType) {
      case 'first_time':
        return _getFirstTimeUserSteps();
      case 'app_tour':
        return _getAppTourSteps();
      case 'setup_guide':
        return _getSetupGuideSteps();
      default:
        return _getFirstTimeUserSteps();
    }
  }

  @override
  Future<List<OnboardingStepModel>> getAppTourSteps() async {
    await Future.delayed(const Duration(milliseconds: _networkDelayMs));
    return _getAppTourSteps();
  }

  @override
  Future<List<OnboardingStepModel>> getSetupGuideSteps() async {
    await Future.delayed(const Duration(milliseconds: _networkDelayMs));
    return _getSetupGuideSteps();
  }

  @override
  Future<List<OnboardingStepModel>> getFeatureTutorialSteps(
    String featureName,
  ) async {
    await Future.delayed(const Duration(milliseconds: _networkDelayMs));

    switch (featureName) {
      case 'wealth_actions':
        return _getWealthActionsTutorial();
      case 'spending_trends':
        return _getSpendingTrendsTutorial();
      case 'portfolio':
        return _getPortfolioTutorial();
      case 'stocks':
        return _getStocksTutorial();
      default:
        return [];
    }
  }

  // ============== FIRST TIME USER FLOW ==============
  List<OnboardingStepModel> _getFirstTimeUserSteps() {
    return [
      OnboardingStepModel(
        id: 'welcome_1',
        title: 'Welcome to WealthVault',
        description:
            'Your personal financial companion to build and protect your wealth securely.',
        icon: 'security',
        colorHex: '#6750A4',
        imageAsset: 'assets/onboarding/welcome_illustration.png',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'welcome_2',
        title: 'Smart Recommendations',
        description:
            'Get AI-powered suggestions tailored to your financial goals and profile.',
        icon: 'lightbulb_fill',
        colorHex: '#FFC107',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'welcome_3',
        title: 'Track Your Progress',
        description:
            'Monitor spending patterns, savings trends, and investment portfolio in real-time.',
        icon: 'chart_line_uptrend',
        colorHex: '#4CAF50',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'welcome_4',
        title: 'Secure & Private',
        description:
            'Your data is encrypted and protected with military-grade security standards.',
        icon: 'lock_fill',
        colorHex: '#2196F3',
        ctaText: 'Let\'s Go!',
        isLastStep: true,
      ),
    ];
  }

  // ============== APP TOUR FLOW ==============
  List<OnboardingStepModel> _getAppTourSteps() {
    return [
      OnboardingStepModel(
        id: 'tour_1',
        title: 'Dashboard Overview',
        description:
            'Your dashboard shows a snapshot of your accounts, spending, and financial health.',
        icon: 'dashboard',
        colorHex: '#6750A4',
        ctaText: 'Next',
        isLastStep: false,
        metadata: {'highlightRegion': 'dashboard_section'},
      ),
      OnboardingStepModel(
        id: 'tour_2',
        title: 'Accounts & Cards',
        description:
            'Manage all your bank accounts, credit cards, and digital wallets in one place.',
        icon: 'credit_card',
        colorHex: '#2196F3',
        ctaText: 'Next',
        isLastStep: false,
        metadata: {'highlightRegion': 'accounts_section'},
      ),
      OnboardingStepModel(
        id: 'tour_3',
        title: 'Market Insights',
        description:
            'Explore stocks, mutual funds, and get real-time market analysis and recommendations.',
        icon: 'trending_up',
        colorHex: '#4CAF50',
        ctaText: 'Next',
        isLastStep: false,
        metadata: {'highlightRegion': 'markets_section'},
      ),
      OnboardingStepModel(
        id: 'tour_4',
        title: 'Spending & Savings',
        description:
            'Track your spending patterns and monitor your savings goals with detailed analytics.',
        icon: 'analytics',
        colorHex: '#FF9800',
        ctaText: 'Next',
        isLastStep: false,
        metadata: {'highlightRegion': 'insights_section'},
      ),
      OnboardingStepModel(
        id: 'tour_5',
        title: 'Wealth Building',
        description:
            'Access guided activities to start SIPs, optimize taxes, and build healthy financial habits.',
        icon: 'trending_up',
        colorHex: '#9C27B0',
        ctaText: 'Start Exploring!',
        isLastStep: true,
        metadata: {'highlightRegion': 'wealth_section'},
      ),
    ];
  }

  // ============== SETUP GUIDE FLOW ==============
  List<OnboardingStepModel> _getSetupGuideSteps() {
    return [
      OnboardingStepModel(
        id: 'setup_1',
        title: 'Complete Your Profile',
        description:
            'Add your personal information to get personalized recommendations.',
        icon: 'person_add',
        colorHex: '#6750A4',
        ctaText: 'Go to Profile',
        isLastStep: false,
        metadata: {'actionRoute': '/profile'},
      ),
      OnboardingStepModel(
        id: 'setup_2',
        title: 'Link Your Accounts',
        description:
            'Connect your bank accounts to sync transactions automatically.',
        icon: 'account_balance',
        colorHex: '#2196F3',
        ctaText: 'Link Accounts',
        isLastStep: false,
        metadata: {'actionRoute': '/accounts'},
      ),
      OnboardingStepModel(
        id: 'setup_3',
        title: 'Set Financial Goals',
        description:
            'Define your financial goals to get targeted recommendations and tracking.',
        icon: 'flag_fill',
        colorHex: '#F44336',
        ctaText: 'Add Goals',
        isLastStep: false,
        metadata: {'actionRoute': '/goals'},
      ),
      OnboardingStepModel(
        id: 'setup_4',
        title: 'Enable Security',
        description:
            'Set up biometric authentication and 2FA for enhanced security.',
        icon: 'security',
        colorHex: '#4CAF50',
        ctaText: 'Enable Security',
        isLastStep: false,
        metadata: {'actionRoute': '/security'},
      ),
      OnboardingStepModel(
        id: 'setup_5',
        title: 'Setup Complete!',
        description:
            'You\'re all set! Start exploring your financial dashboard now.',
        icon: 'check_circle',
        colorHex: '#4CAF50',
        ctaText: 'Done',
        isLastStep: true,
      ),
    ];
  }

  // ============== FEATURE-SPECIFIC TUTORIALS ==============

  List<OnboardingStepModel> _getWealthActionsTutorial() {
    return [
      OnboardingStepModel(
        id: 'wealth_1',
        title: 'Wealth Building Activities',
        description:
            'Interactive guided activities to implement wealth-building strategies.',
        icon: 'trending_up',
        colorHex: '#9C27B0',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'wealth_2',
        title: 'Start a SIP',
        description:
            'Set up a Systematic Investment Plan with a simple 5-step wizard.',
        icon: 'trending_up',
        colorHex: '#2196F3',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'wealth_3',
        title: 'Optimize Spending',
        description:
            'Analyze your spending and identify areas to save more effectively.',
        icon: 'shopping_cart',
        colorHex: '#FF9800',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'wealth_4',
        title: 'Tax Savings',
        description:
            'Choose tax-efficient investment options and save up to ₹44,850 annually.',
        icon: 'percent',
        colorHex: '#4CAF50',
        ctaText: 'Got it!',
        isLastStep: true,
      ),
    ];
  }

  List<OnboardingStepModel> _getSpendingTrendsTutorial() {
    return [
      OnboardingStepModel(
        id: 'spending_1',
        title: 'Spending Analysis',
        description: 'View your spending patterns across different categories.',
        icon: 'analytics',
        colorHex: '#FF9800',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'spending_2',
        title: 'Category Breakdown',
        description:
            'See how your money is distributed across groceries, entertainment, shopping, etc.',
        icon: 'pie_chart',
        colorHex: '#2196F3',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'spending_3',
        title: 'Find Savings',
        description:
            'Identify categories where you can reduce spending and save more.',
        icon: 'lightbulb_fill',
        colorHex: '#FFC107',
        ctaText: 'Understood!',
        isLastStep: true,
      ),
    ];
  }

  List<OnboardingStepModel> _getPortfolioTutorial() {
    return [
      OnboardingStepModel(
        id: 'portfolio_1',
        title: 'Your Investment Portfolio',
        description: 'Track all your stocks, mutual funds, and investments.',
        icon: 'pie_chart',
        colorHex: '#4CAF50',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'portfolio_2',
        title: 'Asset Allocation',
        description:
            'See how your portfolio is distributed across different asset classes.',
        icon: 'balance',
        colorHex: '#2196F3',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'portfolio_3',
        title: 'Performance Tracking',
        description:
            'Monitor your gains, losses, and overall portfolio performance.',
        icon: 'trending_up',
        colorHex: '#4CAF50',
        ctaText: 'Done!',
        isLastStep: true,
      ),
    ];
  }

  List<OnboardingStepModel> _getStocksTutorial() {
    return [
      OnboardingStepModel(
        id: 'stocks_1',
        title: 'Stock Market',
        description: 'Search and analyze stocks in real-time.',
        icon: 'trending_up',
        colorHex: '#4CAF50',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'stocks_2',
        title: 'Stock Analysis',
        description:
            'Get detailed charts, technical analysis, and expert recommendations.',
        icon: 'analytics',
        colorHex: '#2196F3',
        ctaText: 'Next',
        isLastStep: false,
      ),
      OnboardingStepModel(
        id: 'stocks_3',
        title: 'Build Watchlist',
        description:
            'Create watchlists of your favorite stocks for quick access.',
        icon: 'star_fill',
        colorHex: '#FFC107',
        ctaText: 'Start Exploring!',
        isLastStep: true,
      ),
    ];
  }
}
