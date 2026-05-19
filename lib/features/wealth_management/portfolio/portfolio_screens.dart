import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/features/wealth_management/portfolio/domain/entities/investment.dart';
import 'package:WealthVault/features/wealth_management/portfolio/presentation/providers/investments_providers.dart';

// ==================== REUSABLE WIDGETS ====================

class DonutChartWidget extends StatelessWidget {
  final Map<String, double> data;
  final List<Color> colors;
  final String title;
  final String centerText;

  const DonutChartWidget({
    super.key,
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
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900)),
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
                      padding:
                          const EdgeInsets.only(bottom: UIConstants.spacing8),
                      child: Row(children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                              color: colors[idx % colors.length],
                              shape: BoxShape.circle),
                        ),
                        const SizedBox(width: UIConstants.spacing8),
                        Expanded(
                            child: Text(e.key,
                                style: const TextStyle(
                                    fontSize: 11, color: AppTheme.grey700))),
                        Text(
                            '${total > 0 ? ((e.value / total) * 100).toStringAsFixed(0) : 0}%',
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w600)),
                      ]),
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
                      gradient: LinearGradient(colors: [
                        AppTheme.primaryColor.withValues(alpha: 0.8),
                        AppTheme.primaryColor.withValues(alpha: 0.3),
                      ]),
                    ),
                    child: Center(
                        child: Text(centerText,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white))),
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

class _HoldingCard extends StatelessWidget {
  final Investment investment;
  const _HoldingCard({required this.investment});

  @override
  Widget build(BuildContext context) {
    final isGain = investment.profitLoss >= 0;
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(children: [
        Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
                child: Text(investment.symbol.isNotEmpty
                    ? investment.symbol[0]
                    : '?',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor))),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(investment.symbol,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: UIConstants.spacing2),
              Row(children: [
                Text(investment.investmentType,
                    style: const TextStyle(
                        fontSize: 10, color: AppTheme.grey600)),
                const SizedBox(width: UIConstants.spacing8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: UIConstants.spacing4,
                      vertical: UIConstants.spacing2),
                  decoration: BoxDecoration(
                    color: isGain
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.red.withValues(alpha: 0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Text(
                      '${isGain ? '+' : ''}${investment.profitLossPct.toStringAsFixed(1)}%',
                      style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isGain ? Colors.green : Colors.red)),
                ),
              ]),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('₹${investment.currentValue.toStringAsFixed(0)}',
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: UIConstants.spacing2),
            Text(
                '${isGain ? '+' : ''}₹${investment.profitLoss.toStringAsFixed(0)}',
                style: TextStyle(
                    fontSize: 10,
                    color: isGain ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600)),
          ]),
        ]),
        const SizedBox(height: UIConstants.spacing12),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (investment.currentValue /
                    (investment.amount > 0 ? investment.amount : 1))
                .clamp(0.0, 2.0) /
                2,
            minHeight: 4,
            backgroundColor: AppTheme.grey200,
            valueColor:
                AlwaysStoppedAnimation<Color>(isGain ? Colors.green : Colors.red),
          ),
        ),
      ]),
    );
  }
}

// ==================== PORTFOLIO SCREEN ====================

class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final investmentsAsync = ref.watch(investmentsProvider);
    final portfolioAsync = ref.watch(portfolioProvider);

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
        body: investmentsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('Failed to load portfolio',
                  style: const TextStyle(color: AppTheme.grey600)),
              const SizedBox(height: UIConstants.spacing12),
              ElevatedButton(
                  onPressed: () =>
                      ref.read(investmentsProvider.notifier).refresh(),
                  child: const Text('Retry')),
            ]),
          ),
          data: (investments) {
            final totalInvested =
                investments.fold<double>(0, (s, i) => s + i.amount);
            final totalValue =
                investments.fold<double>(0, (s, i) => s + i.currentValue);
            final totalGain = totalValue - totalInvested;
            final gainPct =
                totalInvested > 0 ? (totalGain / totalInvested) * 100 : 0.0;

            final allocationByType = <String, double>{};
            for (final inv in investments) {
              allocationByType[inv.investmentType] =
                  (allocationByType[inv.investmentType] ?? 0) +
                      inv.currentValue;
            }

            return TabBarView(children: [
              _buildOverviewTab(context, totalInvested, totalValue, totalGain,
                  gainPct, portfolioAsync),
              _buildHoldingsTab(context, ref, investments),
              _buildPerformanceTab(context, investments),
              _buildAllocationTab(context, allocationByType),
            ]);
          },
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
    AsyncValue<dynamic> portfolioAsync,
  ) {
    final isGain = gain >= 0;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(UIConstants.spacing24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.primaryColor.withValues(alpha: 0.8),
                AppTheme.primaryColor.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Total Portfolio Value',
                style: TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: UIConstants.spacing8),
            Text('₹${(value / 100000).toStringAsFixed(1)}L',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: UIConstants.spacing16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Invested',
                    style: TextStyle(color: Colors.white70, fontSize: 11)),
                const SizedBox(height: UIConstants.spacing4),
                Text('₹${(invested / 100000).toStringAsFixed(1)}L',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const Text('Gain',
                    style: TextStyle(color: Colors.white70, fontSize: 11)),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                    '${isGain ? '+' : ''}₹${(gain / 1000).toStringAsFixed(0)}K (${gainPct.toStringAsFixed(1)}%)',
                    style: TextStyle(
                        color: isGain ? Colors.green[200] : Colors.red[200],
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
              ]),
            ]),
          ]),
        ),
        const SizedBox(height: UIConstants.spacing16),
        portfolioAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => const SizedBox.shrink(),
          data: (portfolio) {
            if (portfolio == null) return const SizedBox.shrink();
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
                    const Text('Portfolio Summary',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.grey900)),
                    const SizedBox(height: UIConstants.spacing8),
                    Text(portfolio.toString(),
                        style: const TextStyle(
                            fontSize: 11, color: AppTheme.grey700)),
                  ]),
            );
          },
        ),
      ]),
    );
  }

  Widget _buildHoldingsTab(
      BuildContext context, WidgetRef ref, List<Investment> investments) {
    if (investments.isEmpty) {
      return const Center(
          child: Text('No holdings yet', style: TextStyle(color: AppTheme.grey600)));
    }
    return RefreshIndicator(
      onRefresh: () => ref.read(investmentsProvider.notifier).refresh(),
      child: ListView.builder(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        itemCount: investments.length,
        itemBuilder: (_, i) => _HoldingCard(investment: investments[i]),
      ),
    );
  }

  Widget _buildPerformanceTab(
      BuildContext context, List<Investment> investments) {
    if (investments.isEmpty) {
      return const Center(child: Text('No data'));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Holdings Performance',
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppTheme.grey900)),
        const SizedBox(height: UIConstants.spacing16),
        Container(
          padding: const EdgeInsets.all(UIConstants.spacing16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            border: Border.all(color: AppTheme.grey200),
          ),
          child: Column(children: [
            ...investments.map((inv) => Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: UIConstants.spacing8),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(inv.symbol,
                            style: const TextStyle(
                                fontSize: 11, color: AppTheme.grey700)),
                        Text(
                            '${inv.profitLossPct >= 0 ? '+' : ''}${inv.profitLossPct.toStringAsFixed(1)}%',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: inv.profitLossPct >= 0
                                    ? Colors.green
                                    : Colors.red)),
                      ]),
                )),
          ]),
        ),
      ]),
    );
  }

  Widget _buildAllocationTab(
      BuildContext context, Map<String, double> allocation) {
    if (allocation.isEmpty) {
      return const Center(child: Text('No data'));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: DonutChartWidget(
        data: allocation,
        colors: [
          Colors.blue,
          Colors.purple,
          AppTheme.primaryColor,
          Colors.orange,
          Colors.green,
        ],
        title: 'Asset Type Allocation',
        centerText: 'Portfolio\nBreakdown',
      ),
    );
  }
}
