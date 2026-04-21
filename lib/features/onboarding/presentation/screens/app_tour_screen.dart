import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:secure_wealth_guardian/features/onboarding/presentation/providers/onboarding_providers.dart';

/// App tour screen for showing users around the main features
/// Displayed after first onboarding for returning users
class AppTourScreen extends ConsumerStatefulWidget {
  /// Optional initial step index
  final int initialStep;

  const AppTourScreen({
    Key? key,
    this.initialStep = 0,
  }) : super(key: key);

  @override
  ConsumerState<AppTourScreen> createState() => _AppTourScreenState();
}

class _AppTourScreenState extends ConsumerState<AppTourScreen> {
  late PageController _pageController;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
    _pageController = PageController(initialPage: _currentStep);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep(int totalSteps) {
    if (_currentStep < totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _completeAppTour();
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

  void _skipTour() {
    _completeAppTour();
  }

  Future<void> _completeAppTour() async {
    final notifier = ref.read(onboardingProgressProvider.notifier);
    await notifier.completeAppTour();

    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final stepsAsync = ref.watch(appTourStepsProvider);

    return Scaffold(
      body: stepsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Error loading app tour'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text('Skip'),
              ),
            ],
          ),
        ),
        data: (steps) => _buildTourContent(steps),
      ),
    );
  }

  Widget _buildTourContent(List<OnboardingStep> steps) {
    return SafeArea(
      child: Column(
        children: [
          // Skip button
          Align(
            alignment: Alignment.topRight,
            child: TextButton(
              onPressed: _skipTour,
              child: const Text('Skip'),
            ),
          ),

          // PageView for steps
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: steps.length,
              onPageChanged: (index) {
                setState(() => _currentStep = index);
              },
              itemBuilder: (context, index) => _buildStepView(steps[index]),
            ),
          ),

          // Progress indicators
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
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
      ),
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
      'info': Icons.info,
    };
    return iconMap[iconName] ?? Icons.info;
  }
}
