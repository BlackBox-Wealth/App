import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/providers/habits_trends_providers.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/insight_card.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/savings_habit_card.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/spending_habit_card.dart';

/// Main dashboard for habits and trends
class HabitsDashboardScreen extends ConsumerWidget {
  // Mock userId - in real app this would come from auth provider
  static const String mockUserId = 'user_123';

  const HabitsDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spendingHabits = ref.watch(spendingHabitsProvider(mockUserId));
    final savingsHabits = ref.watch(savingsHabitsProvider(mockUserId));
    final insights = ref.watch(financialInsightsProvider(mockUserId));

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(spendingHabitsProvider(mockUserId).notifier).refresh();
        await ref.read(savingsHabitsProvider(mockUserId).notifier).refresh();
        await ref
            .read(financialInsightsProvider(mockUserId).notifier)
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        children: [
          // Header
          Text(
            'Habits & Trends',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            'Monitor your spending and savings patterns',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Financial Insights Section
          insights.when(
            data: (insightsList) {
              if (insightsList.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Financial Insights',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  ...insightsList.map(
                    (insight) => InsightCard(
                      insight: insight,
                      onDismiss: () {
                        // Handle dismiss
                      },
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing24),
                ],
              );
            },
            loading: () => Padding(
              padding: const EdgeInsets.symmetric(
                vertical: UIConstants.spacing16,
              ),
              child: const AppLoadingWidget(),
            ),
            error: (error, stack) => const SizedBox.shrink(),
          ),

          // Spending Habits Section
          Text(
            'Spending Habits',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          spendingHabits.when(
            data: (habits) {
              if (habits.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    child: Center(
                      child: Text(
                        'No spending data available',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                );
              }
              return Column(
                children: habits
                    .map(
                      (habit) => SpendingHabitCard(
                        habit: habit,
                        onTap: () {
                          // Navigate to spending trends screen
                        },
                      ),
                    )
                    .toList(),
              );
            },
            loading: () => const AppLoadingWidget(),
            error: (error, stack) => Card(
              child: Padding(
                padding: const EdgeInsets.all(UIConstants.spacing16),
                child: Center(
                  child: Text(
                    'Error loading spending habits',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Savings Habits Section
          Text(
            'Savings Habits',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          savingsHabits.when(
            data: (habits) {
              if (habits.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    child: Center(
                      child: Text(
                        'No savings habits set up yet',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                );
              }
              return Column(
                children: habits
                    .map(
                      (habit) => SavingsHabitCard(
                        habit: habit,
                        onTap: () {
                          // Navigate to savings trends screen
                        },
                      ),
                    )
                    .toList(),
              );
            },
            loading: () => const AppLoadingWidget(),
            error: (error, stack) => Card(
              child: Padding(
                padding: const EdgeInsets.all(UIConstants.spacing16),
                child: Center(
                  child: Text(
                    'Error loading savings habits',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
