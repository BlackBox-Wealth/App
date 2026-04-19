import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Stock Model
class StockModel {
  final String id;
  final String symbol;
  final String name;
  final String sector;
  final double currentPrice;
  final double change;
  final double changePercent;
  final double dayHigh;
  final double dayLow;
  final double fiftyTwoWeekHigh;
  final double fiftyTwoWeekLow;
  final double pe;
  final double marketCap;
  final double volume;
  final int sentiment; // -100 to 100, negative = bearish, positive = bullish
  final String sentimentLabel; // Bearish, Neutral, Bullish
  final bool inWatchlist;

  StockModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.sector,
    required this.currentPrice,
    required this.change,
    required this.changePercent,
    required this.dayHigh,
    required this.dayLow,
    required this.fiftyTwoWeekHigh,
    required this.fiftyTwoWeekLow,
    required this.pe,
    required this.marketCap,
    required this.volume,
    required this.sentiment,
    required this.sentimentLabel,
    required this.inWatchlist,
  });

  bool get isPositive => change >= 0;
}

/// Stock Price Action Model
class PriceActionModel {
  final String timeframe;
  final double price;

  PriceActionModel({required this.timeframe, required this.price});
}

// ==================== MOCK DATA ====================

class _MockStocksData {
  static final stocks = [
    StockModel(
      id: '1',
      symbol: 'RELIANCE',
      name: 'Reliance Industries',
      sector: 'Energy',
      currentPrice: 2850.45,
      change: 125.45,
      changePercent: 4.6,
      dayHigh: 2890.00,
      dayLow: 2820.50,
      fiftyTwoWeekHigh: 3150.00,
      fiftyTwoWeekLow: 2200.50,
      pe: 28.5,
      marketCap: 18500000000000,
      volume: 25500000,
      sentiment: 65,
      sentimentLabel: 'Bullish',
      inWatchlist: true,
    ),
    StockModel(
      id: '2',
      symbol: 'HDFC',
      name: 'HDFC Bank',
      sector: 'Banking',
      currentPrice: 1620.75,
      change: -45.25,
      changePercent: -2.7,
      dayHigh: 1680.00,
      dayLow: 1610.00,
      fiftyTwoWeekHigh: 1920.00,
      fiftyTwoWeekLow: 1200.00,
      pe: 22.3,
      marketCap: 14200000000000,
      volume: 18900000,
      sentiment: -35,
      sentimentLabel: 'Bearish',
      inWatchlist: false,
    ),
    StockModel(
      id: '3',
      symbol: 'INFY',
      name: 'Infosys',
      sector: 'IT',
      currentPrice: 1580.20,
      change: 85.60,
      changePercent: 5.7,
      dayHigh: 1620.00,
      dayLow: 1540.00,
      fiftyTwoWeekHigh: 1780.00,
      fiftyTwoWeekLow: 1200.50,
      pe: 32.1,
      marketCap: 6600000000000,
      volume: 9800000,
      sentiment: 45,
      sentimentLabel: 'Bullish',
      inWatchlist: true,
    ),
    StockModel(
      id: '4',
      symbol: 'TCS',
      name: 'Tata Consultancy Services',
      sector: 'IT',
      currentPrice: 3856.50,
      change: 12.30,
      changePercent: 0.32,
      dayHigh: 3920.00,
      dayLow: 3800.00,
      fiftyTwoWeekHigh: 4200.00,
      fiftyTwoWeekLow: 2800.00,
      pe: 28.9,
      marketCap: 15600000000000,
      volume: 12400000,
      sentiment: 25,
      sentimentLabel: 'Neutral',
      inWatchlist: false,
    ),
    StockModel(
      id: '5',
      symbol: 'WIPRO',
      name: 'Wipro',
      sector: 'IT',
      currentPrice: 450.80,
      change: -15.20,
      changePercent: -3.3,
      dayHigh: 470.00,
      dayLow: 445.00,
      fiftyTwoWeekHigh: 650.00,
      fiftyTwoWeekLow: 340.00,
      pe: 18.5,
      marketCap: 1890000000000,
      volume: 45600000,
      sentiment: -28,
      sentimentLabel: 'Bearish',
      inWatchlist: false,
    ),
  ];

  static final priceHistory = [
    PriceActionModel(timeframe: '1Min', price: 2840),
    PriceActionModel(timeframe: '5Min', price: 2835),
    PriceActionModel(timeframe: '15Min', price: 2820),
    PriceActionModel(timeframe: '30Min', price: 2825),
    PriceActionModel(timeframe: '1H', price: 2845),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Stock Card Widget
class StockCardWidget extends StatelessWidget {
  final StockModel stock;
  final VoidCallback onTap;

  const StockCardWidget({
    required this.stock,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(UIConstants.spacing12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stock.symbol,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: UIConstants.spacing2),
                      Text(
                        stock.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 10, color: AppTheme.grey600),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${stock.currentPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: UIConstants.spacing2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: UIConstants.spacing8,
                        vertical: UIConstants.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: stock.isPositive
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusSmall),
                      ),
                      child: Text(
                        '${stock.isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: stock.isPositive ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing8),
            Container(
              padding:
                  const EdgeInsets.symmetric(vertical: UIConstants.spacing4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSentimentBadge(stock.sentiment, stock.sentimentLabel),
                  Text(
                    stock.sector,
                    style:
                        const TextStyle(fontSize: 9, color: AppTheme.grey600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSentimentBadge(int sentiment, String label) {
    Color color = Colors.orange; // Neutral
    if (sentiment > 30) {
      color = Colors.green; // Bullish
    } else if (sentiment < -30) {
      color = Colors.red; // Bearish
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UIConstants.spacing4),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.spacing8, vertical: UIConstants.spacing4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
        ),
        child: Text(
          label,
          style:
              TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}

/// Sentiment Gauge Widget
class SentimentGaugeWidget extends StatelessWidget {
  final int sentiment; // -100 to 100
  final String label;

  const SentimentGaugeWidget({
    required this.sentiment,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    Color gaugeColor = Colors.orange;
    if (sentiment > 30) {
      gaugeColor = Colors.green;
    } else if (sentiment < -30) {
      gaugeColor = Colors.red;
    }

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
            'Sentiment Score',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Center(
            child: Column(
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: gaugeColor,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing12),
                Container(
                  width: 150,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppTheme.grey200,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        width: 75,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            bottomLeft: Radius.circular(6),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 75),
                        width: 75,
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(6),
                            bottomRight: Radius.circular(6),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 75 + (75 * (sentiment / 100)) - 6,
                        top: -2,
                        child: Container(
                          width: 12,
                          height: 16,
                          decoration: BoxDecoration(
                            color: gaugeColor,
                            borderRadius: BorderRadius.circular(2),
                            boxShadow: [
                              BoxShadow(
                                color: gaugeColor.withOpacity(0.3),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: UIConstants.spacing12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Bearish',
                        style: TextStyle(fontSize: 9, color: Colors.red)),
                    Text('${sentiment}',
                        style: const TextStyle(
                            fontSize: 10, fontWeight: FontWeight.bold)),
                    const Text('Bullish',
                        style: TextStyle(fontSize: 9, color: Colors.green)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== STOCK SEARCH SCREEN ====================

class StockSearchScreen extends ConsumerStatefulWidget {
  const StockSearchScreen();

  @override
  ConsumerState<StockSearchScreen> createState() => _StockSearchScreenState();
}

class _StockSearchScreenState extends ConsumerState<StockSearchScreen> {
  late TextEditingController _searchController;
  List<StockModel> filteredStocks = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    filteredStocks = _MockStocksData.stocks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterStocks(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredStocks = _MockStocksData.stocks;
      } else {
        filteredStocks = _MockStocksData.stocks
            .where((stock) =>
                stock.symbol.toUpperCase().contains(query.toUpperCase()) ||
                stock.name.toUpperCase().contains(query.toUpperCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Search Stocks'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            child: TextFormField(
              controller: _searchController,
              onChanged: _filterStocks,
              decoration: InputDecoration(
                hintText: 'Search by symbol or name',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: UIConstants.spacing12,
                  vertical: UIConstants.spacing12,
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredStocks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off,
                            size: 48, color: AppTheme.grey400),
                        const SizedBox(height: UIConstants.spacing12),
                        const Text('No stocks found'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: UIConstants.spacing16),
                    itemCount: filteredStocks.length,
                    itemBuilder: (context, index) {
                      final stock = filteredStocks[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                            bottom: UIConstants.spacing12),
                        child: StockCardWidget(
                          stock: stock,
                          onTap: () => context.push(
                              '/stock-details/${stock.symbol}',
                              extra: stock),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ==================== STOCK DETAILS SCREEN ====================

class StockDetailsScreen extends ConsumerWidget {
  final String symbol;
  final StockModel? stock;

  const StockDetailsScreen({
    required this.symbol,
    this.stock,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayStock =
        stock ?? _MockStocksData.stocks.firstWhere((s) => s.symbol == symbol);
    final priceHistory = _MockStocksData.priceHistory;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.grey50,
        appBar: AppBar(
          title: Text(displayStock.symbol),
          elevation: 0,
          backgroundColor: AppTheme.grey50,
          foregroundColor: Colors.black,
          actions: [
            IconButton(
              icon: Icon(
                displayStock.inWatchlist
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: displayStock.inWatchlist ? Colors.red : null,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          '${displayStock.symbol} ${displayStock.inWatchlist ? 'removed from' : 'added to'} watchlist')),
                );
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Analysis'),
              Tab(text: 'Details'),
            ],
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.grey600,
            indicatorColor: AppTheme.primaryColor,
          ),
        ),
        body: TabBarView(
          children: [
            _buildOverviewTab(context, displayStock),
            _buildAnalysisTab(context, displayStock, priceHistory),
            _buildDetailsTab(context, displayStock),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab(BuildContext context, StockModel stock) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Header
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
                Text(
                  stock.name,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Text(
                  '₹${stock.currentPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: stock.isPositive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Text(
                    '${stock.isPositive ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercent.toStringAsFixed(2)}%)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: stock.isPositive ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),

          // Sentiment
          SentimentGaugeWidget(
            sentiment: stock.sentiment,
            label: stock.sentimentLabel,
          ),
          const SizedBox(height: UIConstants.spacing16),

          // Key Metrics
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
                  'Key Metrics',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildMetricRow('P/E Ratio', '${stock.pe.toStringAsFixed(1)}x'),
                _buildMetricRow(
                    'Day High', '₹${stock.dayHigh.toStringAsFixed(2)}'),
                _buildMetricRow(
                    'Day Low', '₹${stock.dayLow.toStringAsFixed(2)}'),
                _buildMetricRow('52W High',
                    '₹${stock.fiftyTwoWeekHigh.toStringAsFixed(2)}'),
                _buildMetricRow(
                    '52W Low', '₹${stock.fiftyTwoWeekLow.toStringAsFixed(2)}'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisTab(
      BuildContext context, StockModel stock, List<PriceActionModel> history) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  'Technical Indicators',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildIndicatorRow('RSI (14)', '68', Colors.green),
                _buildIndicatorRow('MACD', 'Bullish', Colors.green),
                _buildIndicatorRow(
                    'Moving Avg (50)',
                    '₹${(stock.currentPrice + 50).toStringAsFixed(2)}',
                    Colors.orange),
                _buildIndicatorRow(
                    'Bollinger Bands', 'Within Range', AppTheme.primaryColor),
              ],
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
                  'Recent Price Action',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                ...history.map((h) => _buildPriceRowAction(
                    h.timeframe, '₹${h.price.toStringAsFixed(2)}')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsTab(BuildContext context, StockModel stock) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  'Company Information',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildDetailRow('Symbol', stock.symbol),
                _buildDetailRow('Sector', stock.sector),
                _buildDetailRow('Market Cap',
                    '₹${(stock.marketCap / 10000000000).toStringAsFixed(1)}B'),
                _buildDetailRow('Volume',
                    '${(stock.volume / 1000000).toStringAsFixed(1)}M'),
                _buildDetailRow('Status', 'Active'),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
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
                  'Analyst Recommendation',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Text(
                  stock.sentimentLabel == 'Bullish'
                      ? 'Strong Buy - Technical and sentiment indicators are positive'
                      : stock.sentimentLabel == 'Bearish'
                          ? 'Sell - Consider exiting or waiting for reversal'
                          : 'Hold - Wait for clearer direction',
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.grey700, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          SizedBox(
            width: double.infinity,
            height: UIConstants.buttonHeightLarge,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Buy ${stock.symbol}')),
                );
              },
              child: const Text('Buy Stock'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          Text(value,
              style:
                  const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          Text(value,
              style:
                  const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildIndicatorRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing8,
                vertical: UIConstants.spacing4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRowAction(String timeframe, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(timeframe,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          Text(price,
              style:
                  const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
