import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Stocks Watchlist Screen - Track favorite stocks
class StocksWatchlistScreen extends ConsumerStatefulWidget {
  const StocksWatchlistScreen();

  @override
  ConsumerState<StocksWatchlistScreen> createState() =>
      _StocksWatchlistScreenState();
}

class _StocksWatchlistScreenState extends ConsumerState<StocksWatchlistScreen> {
  final List<Stock> _watchlist = [
    Stock(
      symbol: 'AAPL',
      name: 'Apple Inc.',
      price: 175.50,
      change: 2.45,
      changePercent: 1.42,
      dayHigh: 176.50,
      dayLow: 173.25,
      volume: 52300000,
      marketCap: 2.7e12,
      isFavorite: true,
    ),
    Stock(
      symbol: 'MSFT',
      name: 'Microsoft',
      price: 385.20,
      change: 5.85,
      changePercent: 1.54,
      dayHigh: 388.50,
      dayLow: 382.10,
      volume: 18500000,
      marketCap: 2.87e12,
      isFavorite: true,
    ),
    Stock(
      symbol: 'GOOGL',
      name: 'Alphabet',
      price: 3050.00,
      change: -12.50,
      changePercent: -0.41,
      dayHigh: 3065.25,
      dayLow: 3025.50,
      volume: 1200000,
      marketCap: 2.01e12,
      isFavorite: true,
    ),
    Stock(
      symbol: 'AMZN',
      name: 'Amazon.com',
      price: 185.45,
      change: 3.25,
      changePercent: 1.78,
      dayHigh: 187.20,
      dayLow: 182.30,
      volume: 40500000,
      marketCap: 1.93e12,
      isFavorite: false,
    ),
    Stock(
      symbol: 'TSLA',
      name: 'Tesla',
      price: 242.50,
      change: -8.75,
      changePercent: -3.48,
      dayHigh: 252.80,
      dayLow: 240.15,
      volume: 125600000,
      marketCap: 766e9,
      isFavorite: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final gainers = _watchlist.where((s) => s.change > 0).length;
    final losers = _watchlist.where((s) => s.change < 0).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stocks'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Summary
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      '${_watchlist.length}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const Text('Watching',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '$gainers',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.green),
                    ),
                    const Text('Gainers',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '$losers',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.red),
                    ),
                    const Text('Losers',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Watchlist
          const Text(
            'Your Watchlist',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._watchlist.map((stock) => _buildStockTile(stock)),
        ],
      ),
    );
  }

  Widget _buildStockTile(Stock stock) {
    final isPositive = stock.change >= 0;
    final color = isPositive ? Colors.green : Colors.red;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StockDetailScreen(stock: stock),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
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
                  stock.symbol[0],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    stock.name,
                    style: TextStyle(color: Colors.grey[600], fontSize: 11),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${stock.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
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

/// Stock Detail Screen - Detailed stock information
class StockDetailScreen extends ConsumerWidget {
  final Stock stock;

  const StockDetailScreen({required this.stock});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPositive = stock.change >= 0;
    final color = isPositive ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: Text(stock.symbol),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
                stock.isFavorite ? Icons.favorite : Icons.favorite_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Price Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stock.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Text(
                  '\$${stock.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 32),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(isPositive ? Icons.trending_up : Icons.trending_down,
                        color: color),
                    const SizedBox(width: 8),
                    Text(
                      '${isPositive ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercent.toStringAsFixed(2)}%)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Trading Info
          const Text(
            'Trading Info',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          _buildInfoGrid(
            ['Day High', 'Day Low', 'Volume', 'Market Cap'],
            [
              '\$${stock.dayHigh.toStringAsFixed(2)}',
              '\$${stock.dayLow.toStringAsFixed(2)}',
              '${(stock.volume / 1e6).toStringAsFixed(1)}M',
              '\$${(stock.marketCap / 1e9).toStringAsFixed(1)}B',
            ],
          ),

          const SizedBox(height: 24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Buy'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.trending_up),
                  label: const Text('Sell'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // About
          const Text(
            'About',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[200]!),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${stock.name} is a leading technology company with a focus on innovation and customer experience. The company trades on the ${stock.symbol == 'AAPL' ? 'NASDAQ' : 'NYSE'} with a strong market position.',
              style: TextStyle(color: Colors.grey[700], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoGrid(List<String> labels, List<String> values) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: labels.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                labels[index],
                style: TextStyle(color: Colors.grey[600], fontSize: 11),
              ),
              const SizedBox(height: 4),
              Text(
                values[index],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Help & Support Screen - FAQs and contact support
class HelpSupportScreen extends ConsumerStatefulWidget {
  const HelpSupportScreen();

  @override
  ConsumerState<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends ConsumerState<HelpSupportScreen> {
  int _expandedIndex = -1;

  final List<FAQ> _faqs = [
    FAQ(
      question: 'How do I reset my password?',
      answer:
          'You can reset your password by clicking "Forgot Password" on the login screen, verifying your identity via OTP, and setting a new password.',
    ),
    FAQ(
      question: 'Are my funds safe in SecureWealth?',
      answer:
          'Yes, your funds are protected by bank-level encryption, two-factor authentication, and FDIC insurance up to \$250,000 per bank.',
    ),
    FAQ(
      question: 'How long does a transfer take?',
      answer:
          'Internal transfers complete instantly. ACH transfers to external banks typically take 1-2 business days.',
    ),
    FAQ(
      question: 'What are the fees for using SecureWealth?',
      answer:
          'SecureWealth is free to use. We charge no monthly fees, transfer fees, or hidden charges. Some investments may have associated expense ratios.',
    ),
    FAQ(
      question: 'Can I link multiple bank accounts?',
      answer:
          'Yes, you can link multiple bank accounts from different banks. Each account can be managed individually or as part of your portfolio.',
    ),
    FAQ(
      question: 'How do I enable biometric login?',
      answer:
          'Go to Settings > Security > Biometric Login and follow the prompts to enable fingerprint or face recognition on your device.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Support Options
          const Text(
            'Need Help?',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 16),

          _buildSupportOption(
            'Chat with Support',
            'Get instant help from our support team',
            Icons.chat_bubble_outline,
            Colors.blue,
            () {},
          ),
          _buildSupportOption(
            'Call Us',
            '1-800-SECURE-1 (1-800-732-8731)',
            Icons.phone_outlined,
            Colors.green,
            () {},
          ),
          _buildSupportOption(
            'Email Support',
            'support@securewealth.com',
            Icons.email_outlined,
            Colors.orange,
            () {},
          ),

          const SizedBox(height: 24),

          // FAQs
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._faqs.asMap().entries.map((entry) {
            final index = entry.key;
            final faq = entry.value;
            return _buildFAQItem(faq, index);
          }),

          const SizedBox(height: 24),

          // Additional Resources
          const Text(
            'Additional Resources',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          _buildResourceLink('Security Tips & Guides'),
          _buildResourceLink('Investment Guide'),
          _buildResourceLink('Tax Resources'),
          _buildResourceLink('API Documentation'),
          _buildResourceLink('Community Forum'),
        ],
      ),
    );
  }

  Widget _buildSupportOption(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQItem(FAQ faq, int index) {
    final isExpanded = _expandedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: isExpanded ? AppTheme.primaryColor : Colors.grey[200]!,
        ),
        borderRadius: BorderRadius.circular(12),
        color: isExpanded ? AppTheme.primaryColor.withOpacity(0.05) : null,
      ),
      child: ExpansionTile(
        title: Text(
          faq.question,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        onExpansionChanged: (expanded) {
          setState(() => _expandedIndex = expanded ? index : -1);
        },
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              faq.answer,
              style: TextStyle(color: Colors.grey[700], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResourceLink(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}

// Models
class Stock {
  final String symbol;
  final String name;
  final double price;
  final double change;
  final double changePercent;
  final double dayHigh;
  final double dayLow;
  final double volume;
  final double marketCap;
  final bool isFavorite;

  Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.dayHigh,
    required this.dayLow,
    required this.volume,
    required this.marketCap,
    required this.isFavorite,
  });
}

class FAQ {
  final String question;
  final String answer;

  FAQ({required this.question, required this.answer});
}
