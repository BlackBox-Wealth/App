import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Insight Model
class InsightModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  final double impact; // -1.0 to 1.0 (negative to positive)
  final String category; // Recommendation, Warning, Opportunity
  final String action;

  InsightModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.impact,
    required this.category,
    required this.action,
  });
}

/// Spending Trend Model
class SpendingTrendModel {
  final String month;
  final double amount;

  SpendingTrendModel({required this.month, required this.amount});
}

// ==================== MOCK DATA ====================

class _MockInsightsData {
  static final insights = [
    InsightModel(
      id: '1',
      title: 'Optimize FD Allocation',
      description:
          'Your savings account has ₹2.5L. Consider investing in FDs for better returns (6.5%+ p.a.)',
      icon: '💰',
      impact: 0.8,
      category: 'Opportunity',
      action: 'View FD Plans',
    ),
    InsightModel(
      id: '2',
      title: 'Reduce Dining Expenses',
      description:
          'Your dining expenses are 23% above average. Could save ₹12,000/month by meal planning.',
      icon: '🍽️',
      impact: -0.6,
      category: 'Recommendation',
      action: 'View Breakdown',
    ),
    InsightModel(
      id: '3',
      title: 'Goal Achievement On Track',
      description:
          'Your vacation goal is 68% complete and on pace for target date. Excellent progress!',
      icon: '✈️',
      impact: 0.7,
      category: 'Opportunity',
      action: 'View Goal',
    ),
    InsightModel(
      id: '4',
      title: 'Emergency Fund Below Target',
      description:
          'Your emergency fund should cover 6 months. Currently at 3.2 months. Recommend building it up.',
      icon: '⚠️',
      impact: -0.8,
      category: 'Warning',
      action: 'Set Goal',
    ),
    InsightModel(
      id: '5',
      title: 'Tax Saving Opportunity',
      description:
          'Can save ₹1,12,500 in taxes by investing in 5-year FD. Plan ahead for next fiscal.',
      icon: '📊',
      impact: 0.9,
      category: 'Opportunity',
      action: 'Explore Options',
    ),
  ];

  static final spendingTrends = [
    SpendingTrendModel(month: 'Jan', amount: 45000),
    SpendingTrendModel(month: 'Feb', amount: 52000),
    SpendingTrendModel(month: 'Mar', amount: 48000),
    SpendingTrendModel(month: 'Apr', amount: 61000),
    SpendingTrendModel(month: 'May', amount: 58000),
    SpendingTrendModel(month: 'Jun', amount: 55000),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Simple Bar Chart Widget
class BarChartWidget extends StatelessWidget {
  final List<SpendingTrendModel> data;
  final double maxValue;
  final String title;

  const BarChartWidget({
    required this.data,
    required this.maxValue,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing16),
          SizedBox(
            height: 200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.map((item) {
                final height = (item.amount / maxValue) * 150;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 32,
                      height: height,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.primaryColor.withOpacity(0.8),
                            AppTheme.primaryColor.withOpacity(0.4),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(4),
                          topRight: Radius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing8),
                    Text(
                      item.month,
                      style: const TextStyle(
                          fontSize: 10, color: AppTheme.grey600),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '₹0',
                style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
              ),
              Text(
                '₹${(maxValue / 1000).toStringAsFixed(0)}K',
                style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Insight Card Widget
class InsightCardWidget extends StatelessWidget {
  final InsightModel insight;
  final VoidCallback onActionTap;

  const InsightCardWidget({
    required this.insight,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = AppTheme.grey50;
    Color borderColor = AppTheme.grey200;
    Color accentColor = AppTheme.primaryColor;

    if (insight.category == 'Warning') {
      bgColor = Colors.red.withOpacity(0.05);
      borderColor = Colors.red.withOpacity(0.2);
      accentColor = Colors.red;
    } else if (insight.category == 'Recommendation') {
      bgColor = Colors.orange.withOpacity(0.05);
      borderColor = Colors.orange.withOpacity(0.2);
      accentColor = Colors.orange;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(insight.icon, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: UIConstants.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      insight.title,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: UIConstants.spacing4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: UIConstants.spacing4,
                        vertical: UIConstants.spacing2,
                      ),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusSmall),
                      ),
                      child: Text(
                        insight.category,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: insight.impact > 0
                          ? Colors.green.withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      border: Border.all(
                        color: insight.impact > 0
                            ? Colors.green.withOpacity(0.3)
                            : Colors.red.withOpacity(0.3),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${(insight.impact.abs() * 100).toStringAsFixed(0)}%',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: insight.impact > 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            insight.description,
            style: const TextStyle(
                fontSize: 12, color: AppTheme.grey700, height: 1.5),
          ),
          const SizedBox(height: UIConstants.spacing12),
          SizedBox(
            width: double.infinity,
            height: 36,
            child: OutlinedButton(
              onPressed: onActionTap,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: accentColor),
              ),
              child: Text(
                insight.action,
                style: TextStyle(fontSize: 12, color: accentColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Explanation Widget
class ExplanationWidget extends StatelessWidget {
  final String title;
  final String content;
  final String icon;

  const ExplanationWidget({
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  content,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.grey700, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== INSIGHTS SCREEN ====================

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insights = _MockInsightsData.insights;
    final spendingData = _MockInsightsData.spendingTrends;
    final maxSpending = spendingData.fold<double>(
        0, (max, item) => item.amount > max ? item.amount : max);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.grey50,
        appBar: AppBar(
          title: const Text('Financial Insights'),
          elevation: 0,
          backgroundColor: AppTheme.grey50,
          foregroundColor: Colors.black,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Recommendations'),
              Tab(text: 'Trends'),
              Tab(text: 'Analysis'),
            ],
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.grey600,
            indicatorColor: AppTheme.primaryColor,
          ),
        ),
        body: TabBarView(
          children: [
            _buildRecommendationsTab(context, insights),
            _buildTrendsTab(context, spendingData, maxSpending),
            _buildAnalysisTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationsTab(
      BuildContext context, List<InsightModel> insights) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExplanationWidget(
            icon: '💡',
            title: 'AI-Powered Insights',
            content:
                'Machine learning algorithms analyze your spending patterns and financial goals to provide personalized recommendations.',
          ),
          const SizedBox(height: UIConstants.spacing24),
          Text(
            'Top Recommendations',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ) ??
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing12),
          ...insights.map((insight) => InsightCardWidget(
                insight: insight,
                onActionTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text('${insight.title}: ${insight.action}')),
                  );
                },
              )),
        ],
      ),
    );
  }

  Widget _buildTrendsTab(
      BuildContext context, List<SpendingTrendModel> data, double maxValue) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Spending Trends',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ) ??
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing16),
          BarChartWidget(
            data: data,
            maxValue: maxValue,
            title: 'Monthly Spending Overview',
          ),
          const SizedBox(height: UIConstants.spacing24),
          ExplanationWidget(
            icon: '📈',
            title: 'Trend Analysis',
            content:
                'Your spending shows seasonal patterns. April had a spike due to travel. Recommended average: ₹50K/month.',
          ),
          const SizedBox(height: UIConstants.spacing24),
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(color: AppTheme.grey200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Category Breakdown',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildCategoryRow('Groceries & Dining', 0.28, Colors.green),
                _buildCategoryRow('Transportation', 0.18, Colors.blue),
                _buildCategoryRow('Entertainment', 0.15, Colors.purple),
                _buildCategoryRow('Utilities', 0.12, Colors.orange),
                _buildCategoryRow('Others', 0.27, Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Financial Health',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ) ??
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing16),
          _buildHealthScore(
            title: 'Overall Health Score',
            score: 72,
            description: 'Good - Your savings rate is above average',
          ),
          const SizedBox(height: UIConstants.spacing12),
          _buildHealthScore(
            title: 'Emergency Fund Readiness',
            score: 45,
            description: 'Moderate - Current fund covers 3.2 months',
          ),
          const SizedBox(height: UIConstants.spacing12),
          _buildHealthScore(
            title: 'Investment Diversification',
            score: 58,
            description: 'Fair - Could benefit from more variety',
          ),
          const SizedBox(height: UIConstants.spacing24),
          ExplanationWidget(
            icon: '🎯',
            title: 'Next Steps',
            content:
                'Focus on building your emergency fund to 6 months. Consider setting up a systematic investment plan for long-term wealth creation.',
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow(String label, double percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: UIConstants.spacing8),
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 12)),
          ),
          Text(
            '${(percentage * 100).toStringAsFixed(0)}%',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: UIConstants.spacing8),
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 6,
                backgroundColor: AppTheme.grey200,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthScore(
      {required String title,
      required int score,
      required String description}) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor.withOpacity(0.8),
                  AppTheme.primaryColor.withOpacity(0.4),
                ],
              ),
            ),
            child: Center(
              child: Text(
                '$score',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: UIConstants.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
