import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/extensions.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/providers/habits_trends_providers.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/trend_chart.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/spending_habit_card.dart';

/// Screen displaying detailed spending trends
class SpendingTrendsScreen extends ConsumerStatefulWidget {
  static const String mockUserId = 'user_123';

  const SpendingTrendsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SpendingTrendsScreen> createState() =>
      _SpendingTrendsScreenState();
}

class _SpendingTrendsScreenState extends ConsumerState<SpendingTrendsScreen> {
  int selectedMonths = 6;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final spendingHabits = ref.watch(spendingHabitsProvider(
      SpendingTrendsScreen.mockUserId,
    ));

    final trendData = selectedCategory != null
        ? ref.watch(trendDataProvider(
            (
              userId: SpendingTrendsScreen.mockUserId,
              trendType: 'spending',
              category: selectedCategory,
              habitId: null,
              months: selectedMonths,
            ),
          ))
        : const AsyncValue.loading();

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(spendingHabitsProvider(SpendingTrendsScreen.mockUserId)
                .notifier)
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        children: [
          // Header
          Text(
            'Spending Trends',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            'Analyze your spending patterns over time',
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
              children: [1, 3, 6, 12].map((months) {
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

          // Spending Habits List (Category Selector)
          Text(
            'Select Category',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                children: habits.map((habit) {
                  final isSelected = selectedCategory == habit.category;
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: UIConstants.spacing8,
                    ),
                    child: Card(
                      color:
                          isSelected ? Colors.blue.shade50 : Colors.transparent,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color:
                              isSelected ? Colors.blue : Colors.grey.shade300,
                        ),
                        borderRadius: UIConstants.borderRadiusMedium,
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            selectedCategory =
                                isSelected ? null : habit.category;
                          });
                        },
                        child: Padding(
                          padding:
                              const EdgeInsets.all(UIConstants.spacing8),
                          child: SpendingHabitCard(habit: habit),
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

          if (selectedCategory != null) ...[
            const SizedBox(height: UIConstants.spacing24),
            // Trend Chart
            Text(
              'Trend Chart',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing16),
            trendData.when(
              data: (data) {
                return TrendLineChart(
                  data: data,
                  title: '$selectedCategory - Last $selectedMonths Month(s)',
                  yAxisLabel: 'Amount (₹)',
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
                label: 'Average',
                value: '₹2,500',
              ),
            ),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: _StatCard(
                label: 'Highest',
                value: '₹5,200',
              ),
            ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Lowest',
                value: '₹1,800',
              ),
            ),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: _StatCard(
                label: 'Total',
                value: '₹50,000',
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
                    color: Colors.blue,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
