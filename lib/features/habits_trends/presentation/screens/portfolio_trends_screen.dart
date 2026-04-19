import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/extensions.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/providers/habits_trends_providers.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/widgets/trend_chart.dart';

/// Screen displaying portfolio trends
class PortfolioTrendsScreen extends ConsumerStatefulWidget {
  static const String mockUserId = 'user_123';

  const PortfolioTrendsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<PortfolioTrendsScreen> createState() =>
      _PortfolioTrendsScreenState();
}

class _PortfolioTrendsScreenState extends ConsumerState<PortfolioTrendsScreen> {
  int selectedMonths = 12;

  @override
  Widget build(BuildContext context) {
    final portfolioTrends = ref.watch(portfolioTrendsProvider(
      PortfolioTrendsScreen.mockUserId,
    ));

    final portfolioValueTrend = ref.watch(trendDataProvider(
      (
        userId: PortfolioTrendsScreen.mockUserId,
        trendType: 'portfolio',
        category: null,
        habitId: null,
        months: selectedMonths,
      ),
    ));

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(portfolioTrendsProvider(PortfolioTrendsScreen.mockUserId)
                .notifier)
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        children: [
          // Header
          Text(
            'Portfolio Trends',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            'Monitor your investment performance',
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
                  padding: const EdgeInsets.only(right: UIConstants.spacing8),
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

          // Portfolio Value Trend Chart
          portfolioValueTrend.when(
            data: (data) {
              return TrendLineChart(
                data: data,
                title: 'Portfolio Value - Last $selectedMonths Month(s)',
                yAxisLabel: 'Value (₹)',
                lineColor: const Color(0xFF00BFA5),
                fillColor: const Color(0x2000BFA5),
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

          // Latest Portfolio Details
          portfolioTrends.when(
            data: (trends) {
              if (trends.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    child: Center(
                      child: Text(
                        'No portfolio data available',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                );
              }

              final latest = trends.last;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Portfolio',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  _buildPortfolioCard(context, latest),
                  const SizedBox(height: UIConstants.spacing24),
                  _buildAssetAllocationSection(context, latest),
                  const SizedBox(height: UIConstants.spacing24),
                  _buildPerformanceMetrics(context, latest),
                ],
              );
            },
            loading: () => const AppLoadingWidget(),
            error: (error, stack) => Card(
              child: Padding(
                padding: const EdgeInsets.all(UIConstants.spacing16),
                child: Center(
                  child: Text(
                    'Error loading portfolio data',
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

  Widget _buildPortfolioCard(BuildContext context, dynamic portfolio) {
    final gainColor = portfolio.isInProfit ? Colors.green : Colors.red;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Portfolio Value',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              portfolio.portfolioValue.formatCurrency(),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invested',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      portfolio.investedAmount.formatCurrency(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Gain/Loss',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      portfolio.gains.formatCurrency(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: gainColor,
                          ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Return %',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      '${portfolio.returnsPercent.toStringAsFixed(2)}%',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: gainColor,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetAllocationSection(BuildContext context, dynamic portfolio) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Asset Allocation',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: UIConstants.spacing16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            child: Column(
              children: portfolio.assetAllocation.entries.map<Widget>((entry) {
                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: UIConstants.spacing16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            entry.key,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Text(
                            '${entry.value.toStringAsFixed(1)}%',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: UIConstants.spacing8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          UIConstants.borderRadiusSmall as double,
                        ),
                        child: LinearProgressIndicator(
                          value: entry.value / 100,
                          minHeight: 6,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _getColorForAsset(entry.key),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceMetrics(BuildContext context, dynamic portfolio) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Performance Metrics',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: UIConstants.spacing16),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                label: 'XIRR',
                value: '${portfolio.xirr.toStringAsFixed(2)}%',
              ),
            ),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: _MetricCard(
                label: 'Volatility',
                value: portfolio.volatility.toUpperCase(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getColorForAsset(String assetType) {
    switch (assetType) {
      case 'Stocks':
        return Colors.blue;
      case 'Mutual Funds':
        return Colors.orange;
      case 'Fixed Income':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;

  const _MetricCard({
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
