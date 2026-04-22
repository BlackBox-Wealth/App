import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Market Index Model
class MarketIndexModel {
  final String name;
  final String symbol;
  final double value;
  final double change;
  final double changePercent;
  final String icon;

  MarketIndexModel({
    required this.name,
    required this.symbol,
    required this.value,
    required this.change,
    required this.changePercent,
    required this.icon,
  });

  bool get isPositive => change >= 0;
}

/// Trend Card Model
class TrendCardModel {
  final String title;
  final String description;
  final double change;
  final String trend; // Up, Down, Stable
  final String icon;
  final Color color;

  TrendCardModel({
    required this.title,
    required this.description,
    required this.change,
    required this.trend,
    required this.icon,
    required this.color,
  });
}

/// Market Data Point Model
class MarketDataPointModel {
  final String label;
  final double value;

  MarketDataPointModel({required this.label, required this.value});
}

// ==================== MOCK DATA ====================

class _MockMarketsData {
  static final indices = [
    MarketIndexModel(
      name: 'NIFTY 50',
      symbol: 'NIFTY50',
      value: 23456.75,
      change: 145.25,
      changePercent: 0.62,
      icon: '📈',
    ),
    MarketIndexModel(
      name: 'SENSEX',
      symbol: 'SENSEX',
      value: 77890.45,
      change: 320.50,
      changePercent: 0.41,
      icon: '📊',
    ),
    MarketIndexModel(
      name: 'BANKNIFTY',
      symbol: 'BANKNIFTY',
      value: 48567.20,
      change: -125.80,
      changePercent: -0.26,
      icon: '🏦',
    ),
    MarketIndexModel(
      name: 'FINNIFTY',
      symbol: 'FINNIFTY',
      value: 21234.60,
      change: 89.45,
      changePercent: 0.42,
      icon: '💼',
    ),
  ];

  static final trends = [
    TrendCardModel(
      title: 'Tech Rally',
      description: 'IT stocks surge on strong Q4 earnings',
      change: 3.2,
      trend: 'Up',
      icon: '💻',
      color: Colors.blue,
    ),
    TrendCardModel(
      title: 'Banking Weakness',
      description: 'Interest rate concerns weigh on banks',
      change: -1.8,
      trend: 'Down',
      icon: '🏦',
      color: Colors.red,
    ),
    TrendCardModel(
      title: 'Auto Recovery',
      description: 'Auto sector shows signs of revival',
      change: 2.1,
      trend: 'Up',
      icon: '🚗',
      color: Colors.green,
    ),
    TrendCardModel(
      title: 'Energy Stable',
      description: 'Oil & gas sector consolidating gains',
      change: 0.3,
      trend: 'Stable',
      icon: '⚡',
      color: Colors.orange,
    ),
  ];

  static final intraday = [
    MarketDataPointModel(label: '09:15', value: 23200),
    MarketDataPointModel(label: '10:00', value: 23280),
    MarketDataPointModel(label: '11:00', value: 23320),
    MarketDataPointModel(label: '12:00', value: 23290),
    MarketDataPointModel(label: '13:00', value: 23380),
    MarketDataPointModel(label: '14:00', value: 23420),
    MarketDataPointModel(label: '15:30', value: 23456),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Market Index Card
class MarketIndexCardWidget extends StatelessWidget {
  final MarketIndexModel index;
  final VoidCallback onTap;

  const MarketIndexCardWidget({
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
        ),
        child: Row(
          children: [
            Text(index.icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: UIConstants.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    index.name,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: UIConstants.spacing4),
                  Text(
                    index.symbol,
                    style:
                        const TextStyle(fontSize: 10, color: AppTheme.grey600),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${index.value.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: index.isPositive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Text(
                    '${index.isPositive ? '+' : ''}${index.changePercent.toStringAsFixed(2)}%',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: index.isPositive ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Trend Card Widget
class TrendCardWidget extends StatelessWidget {
  final TrendCardModel trend;
  final VoidCallback onTap;

  const TrendCardWidget({
    required this.trend,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: UIConstants.spacing12),
        padding: const EdgeInsets.all(UIConstants.spacing12),
        width: 200,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              trend.color.withOpacity(0.2),
              trend.color.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: trend.color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(trend.icon, style: const TextStyle(fontSize: 20)),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: trend.color.withOpacity(0.2),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Text(
                    '${trend.trend} ${trend.change.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: trend.color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              trend.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing4),
            Text(
              trend.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 9, color: AppTheme.grey600, height: 1.3),
            ),
          ],
        ),
      ),
    );
  }
}

/// Line Chart Widget (Simple)
class LineChartWidget extends StatelessWidget {
  final List<MarketDataPointModel> data;
  final String title;
  final Color lineColor;

  const LineChartWidget({
    required this.data,
    required this.title,
    this.lineColor = AppTheme.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox();

    final maxValue = data.fold<double>(
        0, (max, item) => item.value > max ? item.value : max);
    final minValue = data.fold<double>(
        double.infinity, (min, item) => item.value < min ? item.value : min);
    final range = maxValue - minValue;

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
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: UIConstants.spacing16),
          SizedBox(
            height: 120,
            child: CustomPaint(
              painter: _LineChartPainter(
                data: data,
                lineColor: lineColor,
                minValue: minValue,
                range: range,
              ),
              size: const Size(double.infinity, 120),
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${minValue.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
              ),
              Text(
                '${maxValue.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<MarketDataPointModel> data;
  final Color lineColor;
  final double minValue;
  final double range;

  _LineChartPainter({
    required this.data,
    required this.lineColor,
    required this.minValue,
    required this.range,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = (size.width / (data.length - 1)) * i;
      final normalized = (data[i].value - minValue) / (range == 0 ? 1 : range);
      final y = size.height - (normalized * size.height);
      points.add(Offset(x, y));
    }

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], paint);
    }

    // Draw dots
    final dotPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;

    for (var point in points) {
      canvas.drawCircle(point, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_LineChartPainter oldDelegate) => false;
}

// ==================== MARKET OVERVIEW SCREEN ====================

class MarketOverviewScreen extends ConsumerWidget {
  const MarketOverviewScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indices = _MockMarketsData.indices;
    final trends = _MockMarketsData.trends;

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Market Overview'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Market Status
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: Colors.green.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: UIConstants.spacing8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Markets Open',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                        const SizedBox(height: UIConstants.spacing2),
                        const Text(
                          'Last updated: 3:30 PM IST',
                          style:
                              TextStyle(fontSize: 10, color: AppTheme.grey600),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Market Indices
            Text(
              'Market Indices',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ) ??
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing12),
            ...indices.map((index) => Padding(
                  padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
                  child: MarketIndexCardWidget(
                    index: index,
                    onTap: () {
                      context.push('/market-details/${index.symbol}',
                          extra: index);
                    },
                  ),
                )),
            const SizedBox(height: UIConstants.spacing24),

            // Trending Now
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Trending Now',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ) ??
                      const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => context.push('/market-trends'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: trends
                    .map((trend) => TrendCardWidget(
                          trend: trend,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${trend.title} details')),
                            );
                          },
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/stock-search'),
                    icon: const Icon(Icons.search),
                    label: const Text('Search Stocks'),
                  ),
                ),
                const SizedBox(width: UIConstants.spacing12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('My Watchlist')),
                      );
                    },
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Watchlist'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== MARKET TRENDS SCREEN ====================

class MarketTrendsScreen extends ConsumerWidget {
  const MarketTrendsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trends = _MockMarketsData.trends;
    final intradayData = _MockMarketsData.intraday;

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Market Trends'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Intraday Chart
            LineChartWidget(
              data: intradayData,
              title: 'NIFTY 50 Intraday',
              lineColor: AppTheme.primaryColor,
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Sector Performance
            Text(
              'Sector Performance',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ) ??
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing12),
            ...trends.map((trend) => Container(
                  margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
                  padding: const EdgeInsets.all(UIConstants.spacing12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    border: Border.all(color: AppTheme.grey200),
                  ),
                  child: Row(
                    children: [
                      Text(trend.icon, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: UIConstants.spacing12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              trend.title,
                              style: const TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: UIConstants.spacing4),
                            Text(
                              trend.description,
                              style: const TextStyle(
                                  fontSize: 10, color: AppTheme.grey600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: UIConstants.spacing8,
                          vertical: UIConstants.spacing4,
                        ),
                        decoration: BoxDecoration(
                          color: trend.color.withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(UIConstants.radiusSmall),
                        ),
                        child: Text(
                          '${trend.trend} ${trend.change.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: trend.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
