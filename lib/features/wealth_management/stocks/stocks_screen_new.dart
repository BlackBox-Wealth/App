import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/features/wealth_management/portfolio/presentation/providers/investments_providers.dart';

class StocksScreenNew extends ConsumerWidget {
  const StocksScreenNew({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stocksAsync = ref.watch(stocksProvider);
    final tipsAsync = ref.watch(firstTimeTipsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Stock Analysis',
            style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
              icon: const Icon(CupertinoIcons.refresh),
              onPressed: () {
                ref.invalidate(stocksProvider);
                ref.invalidate(firstTimeTipsProvider);
              }),
        ],
      ),
      body: stocksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Failed to load stocks',
                style: TextStyle(color: AppTheme.grey600)),
            const SizedBox(height: 12),
            ElevatedButton(
                onPressed: () => ref.invalidate(stocksProvider),
                child: const Text('Retry')),
          ]),
        ),
        data: (stocks) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // First-time tips banner
            tipsAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (tips) {
                if (tips == null) return const SizedBox.shrink();
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Colors.amber.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(children: [
                          Icon(Icons.lightbulb_outline,
                              color: Colors.amber, size: 16),
                          SizedBox(width: 8),
                          Text('First-Time Investor Tips',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Colors.amber)),
                        ]),
                        const SizedBox(height: 8),
                        Text(tips.toString(),
                            style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.grey700,
                                height: 1.5)),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () async {
                            await ref
                                .read(markInvestedProvider.future)
                                .catchError((_) => null);
                            ref.invalidate(firstTimeTipsProvider);
                          },
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero),
                          child: const Text("I've started investing →",
                              style: TextStyle(
                                  fontSize: 11, color: Colors.amber)),
                        ),
                      ]),
                );
              },
            ),

            // Stocks data
            if (stocks is List && stocks.isNotEmpty)
              ...stocks.map((stock) => _StockTile(stock: stock))
            else if (stocks is Map)
              _StockDataCard(data: stocks)
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.grey100)),
                child: Column(children: [
                  const Icon(CupertinoIcons.graph_square,
                      size: 48, color: AppTheme.primaryColor),
                  const SizedBox(height: 12),
                  Text(stocks?.toString() ?? 'No data',
                      style: const TextStyle(
                          color: AppTheme.grey600, fontSize: 12)),
                ]),
              ),
          ]),
        ),
      ),
    );
  }
}

class _StockTile extends StatelessWidget {
  final dynamic stock;
  const _StockTile({required this.stock});

  @override
  Widget build(BuildContext context) {
    if (stock is! Map) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(stock.toString(),
            style: const TextStyle(fontSize: 12, color: AppTheme.grey700)),
      );
    }
    final map = stock as Map;
    final symbol = map['symbol']?.toString() ?? map['ticker']?.toString() ?? '';
    final price = map['price']?.toString() ??
        map['current_price']?.toString() ??
        map['regularMarketPrice']?.toString() ??
        '';
    final change = map['change']?.toString() ??
        map['regularMarketChangePercent']?.toString() ??
        '';
    final isPositive =
        change.isNotEmpty && !change.startsWith('-');

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.grey100)),
      child: Row(children: [
        Expanded(
          child: Text(symbol,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 13)),
        ),
        if (price.isNotEmpty)
          Text('₹$price',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13)),
        if (change.isNotEmpty) ...[
          const SizedBox(width: 8),
          Text('${isPositive ? '+' : ''}$change%',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isPositive ? Colors.green : Colors.red)),
        ],
      ]),
    );
  }
}

class _StockDataCard extends StatelessWidget {
  final Map data;
  const _StockDataCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.grey100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries
            .take(10)
            .map((e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key.toString(),
                            style: const TextStyle(
                                fontSize: 11, color: AppTheme.grey600)),
                        Text(e.value.toString(),
                            style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ]),
                ))
            .toList(),
      ),
    );
  }
}
