import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/onboarding/presentation/providers/onboarding_providers.dart';

/// Feature-specific tutorial screen
/// Shows guided walkthrough for specific features
class FeatureTutorialScreen extends ConsumerStatefulWidget {
  /// Feature name for which to show the tutorial
  final String featureName;

  /// Callback when tutorial is completed
  final VoidCallback? onComplete;

  const FeatureTutorialScreen({
    Key? key,
    required this.featureName,
    this.onComplete,
  }) : super(key: key);

  @override
  ConsumerState<FeatureTutorialScreen> createState() =>
      _FeatureTutorialScreenState();
}

class _FeatureTutorialScreenState extends ConsumerState<FeatureTutorialScreen> {
  late PageController _pageController;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _loadTutorialSteps();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _loadTutorialSteps() {
    Future.microtask(() {
      ref
          .read(featureTutorialStepsProvider(widget.featureName).notifier)
          .loadSteps(widget.featureName);
    });
  }

  void _nextStep(int totalSteps) {
    if (_currentStep < totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _completeTutorial();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _completeTutorial() async {
    final notifier = ref.read(onboardingProgressProvider.notifier);
    await notifier.markFeatureAsViewed(widget.featureName);

    if (widget.onComplete != null) {
      widget.onComplete!();
    } else {
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final stepsAsync =
        ref.watch(featureTutorialStepsProvider(widget.featureName));

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.featureName} Tutorial'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: stepsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error loading tutorial: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
        data: (steps) => steps.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('No tutorial available for this feature'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              )
            : _buildTutorialContent(steps),
      ),
    );
  }

  Widget _buildTutorialContent(List<OnboardingStep> steps) {
    return Column(
      children: [
        // PageView for steps
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentStep = index);
            },
            children: steps.map((step) => _buildStepView(step)).toList(),
          ),
        ),

        // Progress indicators
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              steps.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == _currentStep ? 12 : 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _currentStep
                      ? Colors.blue
                      : Colors.grey.withOpacity(0.3),
                ),
              ),
            ),
          ),
        ),

        // Navigation buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              if (_currentStep > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _previousStep,
                    child: const Text('Back'),
                  ),
                ),
              if (_currentStep > 0) const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _nextStep(steps.length),
                  child: Text(
                    steps[_currentStep].ctaText,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildStepView(OnboardingStep step) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: _parseColor(step.colorHex).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  _getIconData(step.icon),
                  size: 60,
                  color: _parseColor(step.colorHex),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Title
            Text(
              step.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Description
            Text(
              step.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Color _parseColor(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  IconData _getIconData(String iconName) {
    const iconMap = {
      'wealth_1': Icons.trending_up,
      'wealth_2': Icons.trending_up,
      'wealth_3': Icons.shopping_cart,
      'wealth_4': Icons.percent,
      'spending_1': Icons.analytics,
      'spending_2': Icons.pie_chart,
      'spending_3': Icons.lightbulb,
      'portfolio_1': Icons.pie_chart,
      'portfolio_2': Icons.balance,
      'portfolio_3': Icons.trending_up,
      'stocks_1': Icons.trending_up,
      'stocks_2': Icons.analytics,
      'stocks_3': Icons.star,
      'info': Icons.info,
    };
    return iconMap[iconName] ?? _getDefaultIconData(iconName);
  }

  IconData _getDefaultIconData(String iconName) {
    const defaultMap = {
      'security': Icons.security,
      'lightbulb_fill': Icons.lightbulb,
      'chart_line_uptrend': Icons.trending_up,
      'lock_fill': Icons.lock,
      'dashboard': Icons.dashboard,
      'credit_card': Icons.credit_card,
      'trending_up': Icons.trending_up,
      'analytics': Icons.analytics,
      'person_add': Icons.person_add,
      'account_balance': Icons.account_balance,
      'flag_fill': Icons.flag,
      'check_circle': Icons.check_circle,
      'shopping_cart': Icons.shopping_cart,
      'percent': Icons.percent,
      'pie_chart': Icons.pie_chart,
      'balance': Icons.balance,
      'star_fill': Icons.star,
    };
    return defaultMap[iconName] ?? Icons.info;
  }
}
