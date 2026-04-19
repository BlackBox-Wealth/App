import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/extensions.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/providers/habits_trends_providers.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/savings_habit_card.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/trend_chart.dart';

/// Screen displaying detailed savings trends
class SavingsTrendsScreen extends ConsumerStatefulWidget {
  static const String mockUserId = 'user_123';

  const SavingsTrendsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SavingsTrendsScreen> createState() =>
      _SavingsTrendsScreenState();
}

class _SavingsTrendsScreenState extends ConsumerState<SavingsTrendsScreen> {
  int selectedMonths = 12;
  String? selectedHabitId;

  @override
  Widget build(BuildContext context) {
    final savingsHabits = ref.watch(savingsHabitsProvider(
      SavingsTrendsScreen.mockUserId,
    ));

    final trendData = selectedHabitId != null
        ? ref.watch(trendDataProvider(
            (
              userId: SavingsTrendsScreen.mockUserId,
              trendType: 'savings',
              category: null,
              habitId: selectedHabitId,
              months: selectedMonths,
            ),
          ))
        : const AsyncValue.loading();

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(
                savingsHabitsProvider(SavingsTrendsScreen.mockUserId).notifier)
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        children: [
          // Header
          Text(
            'Savings Trends',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            'Track your savings progress',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Time Period Selector
          Text(
            'Time Period',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [3, 6, 12, 24].map((months) {
                return Padding(
                  padding:
                      const EdgeInsets.only(right: UIConstants.spacing8),
                  child: FilterChip(
                    label: Text('$months month${months > 1 ? 's' : ''}'),
                    selected: selectedMonths == months,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => selectedMonths = months);
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Savings Habits List (Habit Selector)
          Text(
            'Select Habit',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                children: habits.map((habit) {
                  final isSelected = selectedHabitId == habit.id;
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: UIConstants.spacing8,
                    ),
                    child: Card(
                      color: isSelected
                          ? Colors.green.shade50
                          : Colors.transparent,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color:
                              isSelected ? Colors.green : Colors.grey.shade300,
                        ),
                        borderRadius: UIConstants.borderRadiusMedium,
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            selectedHabitId = isSelected ? null : habit.id;
                          });
                        },
                        child: Padding(
                          padding:
                              const EdgeInsets.all(UIConstants.spacing8),
                          child: SavingsHabitCard(habit: habit),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const AppLoadingWidget(),
            error: (error, stack) => Card(
              child: Padding(
                padding: const EdgeInsets.all(UIConstants.spacing16),
                child: Center(
                  child: Text(
                    'Error loading habits',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ),

          if (selectedHabitId != null) ...[
            const SizedBox(height: UIConstants.spacing24),
            // Trend Chart
            Text(
              'Progress Chart',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing16),
            trendData.when(
              data: (data) {
                return TrendLineChart(
                  data: data,
                  title: 'Savings Progress - Last $selectedMonths Month(s)',
                  yAxisLabel: 'Amount (₹)',
                  lineColor: Colors.green,
                  fillColor: Colors.green.withOpacity(0.1),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(UIConstants.spacing16),
                child: AppLoadingWidget(),
              ),
              error: (error, stack) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(UIConstants.spacing16),
                  child: Center(
                    child: Text(
                      'Error loading trend data',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: UIConstants.spacing24),
            // Statistics
            _buildStatisticsSection(context),
          ],
        ],
      ),
    );
  }

  Widget _buildStatisticsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: UIConstants.spacing16),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Monthly Avg',
                value: '₹8,300',
              ),
            ),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: _StatCard(
                label: 'Completion',
                value: '90%',
              ),
            ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Projected',
                value: '₹120,000',
              ),
            ),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: _StatCard(
                label: 'Target',
                value: '₹100,000',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
