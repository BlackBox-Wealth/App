import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Wealth Dashboard Screen - Net worth, goals, assets overview
class WealthDashboardScreen extends ConsumerWidget {
  const WealthDashboardScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final netWorth = 125450.50;
    final assets = 145000.00;
    final liabilities = 19549.50;
    final monthlyGrowth = 2345.75;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wealth Dashboard'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Net Worth Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.primaryColor.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Net Worth',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${netWorth.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Monthly Growth',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '+\$${monthlyGrowth.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: const [
                        Icon(Icons.trending_up, color: Colors.green, size: 16),
                        SizedBox(width: 4),
                        Text(
                          '+3.2%',
                          style: TextStyle(
                            color: Colors.green,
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
          const SizedBox(height: 24),

          // Assets vs Liabilities
          Row(
            children: [
              Expanded(
                child: _buildAssetCard('Assets', assets, Colors.green),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildAssetCard('Liabilities', liabilities, Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Breakdown
          const Text(
            'Asset Breakdown',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          _buildBreakdownItem('Savings Accounts', 45000.00, 0.31),
          _buildBreakdownItem('Investments', 65000.00, 0.45),
          _buildBreakdownItem('Crypto', 25000.00, 0.17),
          _buildBreakdownItem('Real Estate', 10000.00, 0.07),

          const SizedBox(height: 24),

          // Goals Progress
          const Text(
            'Financial Goals',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          _buildGoalItem(
            'Emergency Fund',
            'Target: \$25,000',
            18500.00,
            25000.00,
          ),
          _buildGoalItem(
            'Home Down Payment',
            'Target: \$100,000',
            67350.00,
            100000.00,
          ),
          _buildGoalItem(
            'Retirement',
            'Target: \$1,000,000',
            250000.00,
            1000000.00,
          ),
        ],
      ),
    );
  }

  Widget _buildAssetCard(String title, double amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            '\$${(amount / 1000).toStringAsFixed(0)}k',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(String label, double amount, double percentage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12)),
              Text('\$${amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 4,
              backgroundColor: Colors.grey[200],
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${(percentage * 100).toStringAsFixed(1)}% of total',
            style: TextStyle(color: Colors.grey[600], fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalItem(
      String title, String target, double current, double goalAmount) {
    final progress = current / goalAmount;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12)),
              Text(
                '\$${current.toStringAsFixed(0)} / \$${goalAmount.toStringAsFixed(0)}',
                style: TextStyle(color: Colors.grey[600], fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.grey[200],
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${(progress * 100).toStringAsFixed(1)}% complete',
            style: TextStyle(color: Colors.grey[600], fontSize: 10),
          ),
        ],
      ),
    );
  }
}

/// Portfolio Holdings Screen - View investment performance
class PortfolioHoldingsScreen extends ConsumerWidget {
  const PortfolioHoldingsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final holdings = [
      Holding(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        shares: 25,
        buyPrice: 150.00,
        currentPrice: 175.50,
        value: 4387.50,
        gain: 637.50,
        gainPercent: 17.0,
      ),
      Holding(
        symbol: 'MSFT',
        name: 'Microsoft',
        shares: 15,
        buyPrice: 320.00,
        currentPrice: 385.20,
        value: 5778.00,
        gain: 975.00,
        gainPercent: 20.3,
      ),
      Holding(
        symbol: 'GOOGL',
        name: 'Alphabet',
        shares: 10,
        buyPrice: 2800.00,
        currentPrice: 3050.00,
        value: 30500.00,
        gain: 2500.00,
        gainPercent: 8.9,
      ),
      Holding(
        symbol: 'TSLA',
        name: 'Tesla',
        shares: 20,
        buyPrice: 250.00,
        currentPrice: 242.50,
        value: 4850.00,
        gain: -150.00,
        gainPercent: -3.0,
      ),
    ];

    final totalValue = holdings.fold<double>(0, (sum, h) => sum + h.value);
    final totalGain = holdings.fold<double>(0, (sum, h) => sum + h.gain);
    final gainPercent =
        (totalGain / (totalValue - totalGain) * 100).toStringAsFixed(2);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio Holdings'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Overview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.primaryColor.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Portfolio Value',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${totalValue.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Gain',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(
                          '+\$${totalGain.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('Return %',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(
                          '+$gainPercent%',
                          style: const TextStyle(
                            color: Colors.green,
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
          const SizedBox(height: 24),

          // Holdings List
          const Text(
            'Your Holdings',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ...holdings.map((holding) => _buildHoldingTile(holding)),
        ],
      ),
    );
  }

  Widget _buildHoldingTile(Holding holding) {
    final isGain = holding.gain >= 0;
    final gainColor = isGain ? Colors.green : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    holding.symbol[0],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      holding.symbol,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      holding.name,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${holding.value.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '+${holding.shares} shares',
                    style: TextStyle(color: Colors.grey[600], fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${holding.currentPrice.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: gainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${isGain ? '+' : ''}\$${holding.gain.toStringAsFixed(2)} (${holding.gainPercent > 0 ? '+' : ''}${holding.gainPercent.toStringAsFixed(1)}%)',
                  style: TextStyle(
                    color: gainColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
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

/// Markets Overview Screen - Market trends and indices
class MarketsOverviewScreen extends ConsumerWidget {
  const MarketsOverviewScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indices = [
      MarketIndex(
        name: 'S&P 500',
        symbol: '^GSPC',
        value: 5847.33,
        change: 125.42,
        changePercent: 2.19,
      ),
      MarketIndex(
        name: 'Dow Jones',
        symbol: '^DJI',
        value: 56922.05,
        change: 287.15,
        changePercent: 0.51,
      ),
      MarketIndex(
        name: 'NASDAQ',
        symbol: '^IXIC',
        value: 18428.95,
        change: 456.78,
        changePercent: 2.54,
      ),
      MarketIndex(
        name: 'Bitcoin',
        symbol: 'BTC-USD',
        value: 52847.50,
        change: 1250.00,
        changePercent: 2.42,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Markets'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Market Overview',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          ...indices.map((index) => _buildIndexTile(index)),
          const SizedBox(height: 24),
          const Text(
            'Market News',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildNewsItem(
            'Fed Holds Rates Steady',
            'Federal Reserve maintains current interest rates amid economic resilience',
            '2 hours ago',
          ),
          _buildNewsItem(
            'Tech Stocks Rally',
            'Shares of major tech companies surge on strong quarterly earnings',
            '4 hours ago',
          ),
          _buildNewsItem(
            'Markets Close Higher',
            'All major indices end the week on a positive note with strong momentum',
            '1 day ago',
          ),
        ],
      ),
    );
  }

  Widget _buildIndexTile(MarketIndex index) {
    final isPositive = index.change >= 0;
    final color = isPositive ? Colors.green : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                index.name,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                index.symbol,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${index.value.toStringAsFixed(2)}',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${isPositive ? '+' : ''}${index.changePercent.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNewsItem(String title, String description, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(color: Colors.grey[600], fontSize: 11),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 10)),
        ],
      ),
    );
  }
}

// Models
class Holding {
  final String symbol;
  final String name;
  final int shares;
  final double buyPrice;
  final double currentPrice;
  final double value;
  final double gain;
  final double gainPercent;

  Holding({
    required this.symbol,
    required this.name,
    required this.shares,
    required this.buyPrice,
    required this.currentPrice,
    required this.value,
    required this.gain,
    required this.gainPercent,
  });
}

class MarketIndex {
  final String name;
  final String symbol;
  final double value;
  final double change;
  final double changePercent;

  MarketIndex({
    required this.name,
    required this.symbol,
    required this.value,
    required this.change,
    required this.changePercent,
  });
}
