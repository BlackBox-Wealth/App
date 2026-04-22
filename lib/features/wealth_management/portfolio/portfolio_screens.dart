import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Holding Model
class HoldingModel {
  final String id;
  final String name;
  final String type; // Stock, Mutual Fund, FD, Gold, Property
  final double quantity;
  final double currentPrice;
  final double investedAmount;
  final double currentValue;
  final String icon;
  final DateTime purchaseDate;

  HoldingModel({
    required this.id,
    required this.name,
    required this.type,
    required this.quantity,
    required this.currentPrice,
    required this.investedAmount,
    required this.currentValue,
    required this.icon,
    required this.purchaseDate,
  });

  double get gain => currentValue - investedAmount;
  double get gainPercentage =>
      (gain / investedAmount).clamp(-1.0, double.infinity);
  double get daysHeld {
    return DateTime.now().difference(purchaseDate).inDays.toDouble();
  }
}

/// Portfolio Performance Model
class PortfolioPerformanceModel {
  final String period;
  final double returnPercentage;

  PortfolioPerformanceModel({
    required this.period,
    required this.returnPercentage,
  });
}

// ==================== MOCK DATA ====================

class _MockPortfolioData {
  static final holdings = [
    HoldingModel(
      id: '1',
      name: 'Reliance Industries',
      type: 'Stock',
      quantity: 10,
      currentPrice: 2850,
      investedAmount: 25000,
      currentValue: 28500,
      icon: '📈',
      purchaseDate: DateTime.now().subtract(const Duration(days: 120)),
    ),
    HoldingModel(
      id: '2',
      name: 'HDFC Bank',
      type: 'Stock',
      quantity: 5,
      currentPrice: 1620,
      investedAmount: 7500,
      currentValue: 8100,
      icon: '🏦',
      purchaseDate: DateTime.now().subtract(const Duration(days: 180)),
    ),
    HoldingModel(
      id: '3',
      name: 'Axis Mutual Fund Growth',
      type: 'Mutual Fund',
      quantity: 150,
      currentPrice: 450,
      investedAmount: 60000,
      currentValue: 67500,
      icon: '📊',
      purchaseDate: DateTime.now().subtract(const Duration(days: 365)),
    ),
    HoldingModel(
      id: '4',
      name: 'HDFC FD 6.75%',
      type: 'FD',
      quantity: 1,
      currentPrice: 500000,
      investedAmount: 500000,
      currentValue: 516875,
      icon: '🏦',
      purchaseDate: DateTime.now().subtract(const Duration(days: 90)),
    ),
    HoldingModel(
      id: '5',
      name: 'Gold (24K)',
      type: 'Gold',
      quantity: 10,
      currentPrice: 58000,
      investedAmount: 540000,
      currentValue: 580000,
      icon: '💰',
      purchaseDate: DateTime.now().subtract(const Duration(days: 270)),
    ),
  ];

  static final performance = [
    PortfolioPerformanceModel(period: '1M', returnPercentage: 2.3),
    PortfolioPerformanceModel(period: '3M', returnPercentage: 5.8),
    PortfolioPerformanceModel(period: '6M', returnPercentage: 8.2),
    PortfolioPerformanceModel(period: '1Y', returnPercentage: 12.5),
    PortfolioPerformanceModel(period: '3Y', returnPercentage: 24.7),
  ];

  static Map<String, double> getAllocationByAssetClass() {
    return {
      'Stocks': 45000,
      'Mutual Funds': 67500,
      'Fixed Deposits': 516875,
      'Gold': 580000,
    };
  }

  static Map<String, double> getAllocationByRisk() {
    return {
      'Low Risk': 516875 + 580000, // FD + Gold
      'Medium Risk': 67500, // Mutual Fund
      'High Risk': 45000, // Stocks
    };
  }
}

// ==================== REUSABLE WIDGETS ====================

/// Donut Chart Widget
class DonutChartWidget extends StatelessWidget {
  final Map<String, double> data;
  final List<Color> colors;
  final String title;
  final String centerText;

  const DonutChartWidget({
    required this.data,
    required this.colors,
    required this.title,
    required this.centerText,
  });

  @override
  Widget build(BuildContext context) {
    final total = data.values.fold<double>(0, (sum, val) => sum + val);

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
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: data.entries.map((e) {
                    final idx = data.keys.toList().indexOf(e.key);
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: UIConstants.spacing8,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: colors[idx % colors.length],
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: UIConstants.spacing8),
                          Expanded(
                            child: Text(
                              e.key,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.grey700,
                              ),
                            ),
                          ),
                          Text(
                            '${((e.value / total) * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                flex: 1,
                child: Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryColor.withOpacity(0.8),
                          AppTheme.primaryColor.withOpacity(0.3),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        centerText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Holding Card Widget
class HoldingCardWidget extends StatelessWidget {
  final HoldingModel holding;
  final VoidCallback onTap;

  const HoldingCardWidget({required this.holding, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isGain = holding.gain >= 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(holding.icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: UIConstants.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        holding.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: UIConstants.spacing2),
                      Row(
                        children: [
                          Text(
                            holding.type,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.grey600,
                            ),
                          ),
                          const SizedBox(width: UIConstants.spacing8),
                          Container(
                            decoration: BoxDecoration(
                              color: isGain
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                UIConstants.radiusSmall,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: UIConstants.spacing4,
                                vertical: UIConstants.spacing2,
                              ),
                              child: Text(
                                '${isGain ? '+' : ''}${(holding.gainPercentage * 100).toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: isGain ? Colors.green : Colors.red,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${(holding.currentValue / 100000).toStringAsFixed(1)}L',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing2),
                    Text(
                      '₹${(holding.gain / 1000).toStringAsFixed(0)}K gain',
                      style: TextStyle(
                        fontSize: 10,
                        color: isGain ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: 0.6,
                minHeight: 4,
                backgroundColor: AppTheme.grey200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isGain ? Colors.green : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== PORTFOLIO SCREEN ====================

class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final holdings = _MockPortfolioData.holdings;
    final performance = _MockPortfolioData.performance;
    final allocation = _MockPortfolioData.getAllocationByAssetClass();
    final riskAllocation = _MockPortfolioData.getAllocationByRisk();

    final totalInvested = holdings.fold<double>(
      0,
      (sum, h) => sum + h.investedAmount,
    );
    final totalValue = holdings.fold<double>(
      0,
      (sum, h) => sum + h.currentValue,
    );
    final totalGain = totalValue - totalInvested;
    final gainPercentage = (totalGain / totalInvested) * 100;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppTheme.grey50,
        appBar: AppBar(
          title: const Text('Portfolio'),
          elevation: 0,
          backgroundColor: AppTheme.grey50,
          foregroundColor: AppTheme.grey900,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Holdings'),
              Tab(text: 'Performance'),
              Tab(text: 'Allocation'),
            ],
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.grey600,
            indicatorColor: AppTheme.primaryColor,
          ),
        ),
        body: TabBarView(
          children: [
            _buildOverviewTab(
              context,
              totalInvested,
              totalValue,
              totalGain,
              gainPercentage,
            ),
            _buildHoldingsTab(context, holdings),
            _buildPerformanceTab(context, performance),
            _buildAllocationTab(context, allocation, riskAllocation),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab(
    BuildContext context,
    double invested,
    double value,
    double gain,
    double gainPct,
  ) {
    final isGain = gain >= 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Portfolio Value Card
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor.withOpacity(0.8),
                  AppTheme.primaryColor.withOpacity(0.4),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Portfolio Value',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Text(
                  '₹${(value / 100000).toStringAsFixed(1)}L',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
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
                        const Text(
                          'Invested',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        const SizedBox(height: UIConstants.spacing4),
                        Text(
                          '₹${(invested / 100000).toStringAsFixed(1)}L',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Gain',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        const SizedBox(height: UIConstants.spacing4),
                        Text(
                          '₹${(gain / 1000).toStringAsFixed(0)}K (${gainPct.toStringAsFixed(1)}%)',
                          style: TextStyle(
                            color: isGain ? Colors.green[200] : Colors.red[200],
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Quick Stats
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
                  'Holdings',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildStatRow('Total Holdings', '5', '📦'),
                _buildStatRow('Asset Classes', '4', '📊'),
                _buildStatRow('Best Performer', '+14.0%', '📈'),
                _buildStatRow('Avg. Holding Period', '187 days', '⏱️'),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing24),

          // Risk Profile
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.05),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(color: Colors.orange.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Risk Profile',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.65,
                    minHeight: 8,
                    backgroundColor: AppTheme.grey200,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.orange,
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.spacing8),
                const Text(
                  'Moderate - 65% low/medium risk, 35% high risk',
                  style: TextStyle(fontSize: 10, color: AppTheme.grey700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHoldingsTab(BuildContext context, List<HoldingModel> holdings) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Holdings',
            style:
                Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ) ??
                const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          ...holdings.map(
            (holding) => HoldingCardWidget(
              holding: holding,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${holding.name} details')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceTab(
    BuildContext context,
    List<PortfolioPerformanceModel> perf,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Returns by Period',
            style:
                Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ) ??
                const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
          ),
          const SizedBox(height: UIConstants.spacing16),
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
                  'Performance Chart',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing16),
                SizedBox(
                  height: 180,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: perf.map((p) {
                      final height =
                          (p.returnPercentage / 25) * 120; // Normalize to 25%
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 40,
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
                            p.period,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.grey600,
                            ),
                          ),
                          Text(
                            '${p.returnPercentage.toStringAsFixed(1)}%',
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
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
                  'Performance Summary',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing12),
                ..._buildPerformanceRows(perf),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPerformanceRows(List<PortfolioPerformanceModel> perf) {
    final List<Widget> rows = [];
    for (int i = 0; i < perf.length; i++) {
      rows.add(
        _buildPerfRow(
          perf[i].period,
          '${perf[i].returnPercentage.toStringAsFixed(1)}%',
        ),
      );
      if (i < perf.length - 1) {
        rows.add(const Divider(height: 1));
      }
    }
    return rows;
  }

  Widget _buildPerfRow(String period, String return_) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            period,
            style: const TextStyle(fontSize: 11, color: AppTheme.grey700),
          ),
          Text(
            return_,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllocationTab(
    BuildContext context,
    Map<String, double> allocation,
    Map<String, double> riskAllocation,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DonutChartWidget(
            data: allocation,
            colors: [
              Colors.blue,
              Colors.purple,
              AppTheme.primaryColor,
              Colors.orange,
            ],
            title: 'Asset Class Allocation',
            centerText: 'Diversified\nPortfolio',
          ),
          const SizedBox(height: UIConstants.spacing24),
          DonutChartWidget(
            data: riskAllocation,
            colors: [Colors.green, Colors.orange, Colors.red],
            title: 'Risk Allocation',
            centerText: 'Moderate\nRisk Profile',
          ),
          const SizedBox(height: UIConstants.spacing24),
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(color: Colors.blue.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rebalancing Suggestion',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing8),
                const Text(
                  'Consider increasing equity exposure from 45% to 55% for better long-term growth. Your age and risk appetite suggest a more aggressive allocation.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.grey700,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, String icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: UIConstants.spacing8),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppTheme.grey700),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
