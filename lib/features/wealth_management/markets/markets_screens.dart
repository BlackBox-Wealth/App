import 'dart:async';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/core/utils/animation_utils.dart';

// ==================== MODELS ====================

class MarketIndexModel {
  final String name;
  final String symbol;
  final double value;
  final double change;
  final double changePercent;
  final String icon;
  final bool isGlobal;
  final List<double>? sparkline;

  MarketIndexModel({
    required this.name,
    required this.symbol,
    required this.value,
    required this.change,
    required this.changePercent,
    required this.icon,
    this.isGlobal = false,
    this.sparkline,
  });

  bool get isPositive => change >= 0;

  MarketIndexModel copyWith({
    double? value,
    double? change,
    double? changePercent,
    List<double>? sparkline,
  }) {
    return MarketIndexModel(
      name: name,
      symbol: symbol,
      value: value ?? this.value,
      change: change ?? this.change,
      changePercent: changePercent ?? this.changePercent,
      icon: icon,
      isGlobal: isGlobal,
      sparkline: sparkline ?? this.sparkline,
    );
  }
}

class MarketNewsModel {
  final String title;
  final String source;
  final String time;
  final String imageUrl;
  final String category;

  MarketNewsModel({
    required this.title,
    required this.source,
    required this.time,
    required this.imageUrl,
    required this.category,
  });
}

class TrendCardModel {
  final String title;
  final String description;
  final double change;
  final String trend;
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

class MarketDataPointModel {
  final String label;
  final double value;

  MarketDataPointModel({required this.label, required this.value});
}

// ==================== PROVIDERS ====================

final marketIndicesProvider =
    StateNotifierProvider<MarketIndicesNotifier, List<MarketIndexModel>>((ref) {
      return MarketIndicesNotifier();
    });

class MarketIndicesNotifier extends StateNotifier<List<MarketIndexModel>> {
  Timer? _timer;

  MarketIndicesNotifier() : super(_initialIndices) {
    _startSimulatedUpdates();
  }

  static final _initialIndices = [
    MarketIndexModel(
      name: 'NIFTY 50',
      symbol: 'NIFTY50',
      value: 23456.75,
      change: 145.25,
      changePercent: 0.62,
      icon: '📈',
      sparkline: [23200, 23350, 23280, 23400, 23380, 23456],
    ),
    MarketIndexModel(
      name: 'SENSEX',
      symbol: 'SENSEX',
      value: 77890.45,
      change: 320.50,
      changePercent: 0.41,
      icon: '📊',
      sparkline: [77200, 77500, 77400, 77800, 77750, 77890],
    ),
    MarketIndexModel(
      name: 'BANKNIFTY',
      symbol: 'BANKNIFTY',
      value: 48567.20,
      change: -125.80,
      changePercent: -0.26,
      icon: '🏦',
      sparkline: [48800, 48700, 48750, 48600, 48650, 48567],
    ),
    MarketIndexModel(
      name: 'NASDAQ',
      symbol: 'IXIC',
      value: 17857.03,
      change: 21.08,
      changePercent: 0.12,
      icon: '🇺🇸',
      isGlobal: true,
      sparkline: [17800, 17820, 17810, 17840, 17850, 17857],
    ),
    MarketIndexModel(
      name: 'S&P 500',
      symbol: 'SPX',
      value: 5473.23,
      change: 13.80,
      changePercent: 0.25,
      icon: '🌍',
      isGlobal: true,
      sparkline: [5450, 5460, 5455, 5465, 5470, 5473],
    ),
    MarketIndexModel(
      name: 'FTSE 100',
      symbol: 'FTSE',
      value: 8205.11,
      change: -45.20,
      changePercent: -0.55,
      icon: '🇬🇧',
      isGlobal: true,
      sparkline: [8260, 8240, 8250, 8220, 8210, 8205],
    ),
  ];

  void _startSimulatedUpdates() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) return;
      state = state.map((index) {
        final randomChange = (DateTime.now().millisecond % 10 - 5) * 1.5;
        final newValue = index.value + randomChange;
        final newChange = index.change + randomChange;
        final newPercent = (newChange / (newValue - newChange)) * 100;

        final newSparkline =
            index.sparkline != null
                ? List<double>.from(index.sparkline!)
                : <double>[];
        if (newSparkline.isNotEmpty) {
          newSparkline.removeAt(0);
        }
        newSparkline.add(newValue);

        return index.copyWith(
          value: newValue,
          change: newChange,
          changePercent: newPercent,
          sparkline: newSparkline,
        );
      }).toList();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

// ==================== DESIGN TOKENS ====================

class _T {
  static const Color bg = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFF1F5F9);
  static const Color darkBorder = Color(0xFFE2E8F0);

  static const Color textPri = Color(0xFF0F172A);
  static const Color textSec = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEFF6FF);

  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFFECFDF5);
  static const Color successDark = Color(0xFF064E3B);

  static const Color danger = Color(0xFFEF4444);
  static const Color dangerLight = Color(0xFFFEF2F2);
  static const Color dangerDark = Color(0xFF7F1D1D);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFFFBEB);

  static const LinearGradient heroGrad = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
  );

  static final List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
}

// ==================== MARKET OVERVIEW SCREEN ====================

class MarketOverviewScreen extends ConsumerStatefulWidget {
  const MarketOverviewScreen({super.key});

  @override
  ConsumerState<MarketOverviewScreen> createState() =>
      _MarketOverviewScreenState();
}

class _MarketOverviewScreenState extends ConsumerState<MarketOverviewScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _searchExpanded = false;
  late AnimationController _searchAnimController;
  late Animation<double> _searchHeightAnim;
  final FocusNode _searchFocusNode = FocusNode();

  final List<String> _searchSuggestions = [
    'Nifty 50',
    'HDFC Bank',
    'Reliance Industries',
    'Infosys',
    'TCS',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _searchAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _searchHeightAnim = Tween<double>(begin: 50.0, end: 300.0).animate(
      CurvedAnimation(parent: _searchAnimController, curve: Curves.easeOut),
    );
    _searchFocusNode.addListener(() {
      if (_searchFocusNode.hasFocus && !_searchExpanded) {
        setState(() => _searchExpanded = true);
        _searchAnimController.forward();
      }
    });
  }

  void _collapseSearch() {
    setState(() {
      _searchExpanded = false;
      _searchQuery = '';
      _searchController.clear();
    });
    _searchAnimController.reverse();
    _searchFocusNode.unfocus();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchAnimController.dispose();
    super.dispose();
  }

  final List<MarketNewsModel> _news = [
    MarketNewsModel(
      title:
          'Global Markets Rally as Inflation Data Cools Faster Than Expected',
      source: 'Wall Street Journal',
      time: '12m ago',
      category: 'Global',
      imageUrl:
          'https://images.unsplash.com/photo-1611974717482-952a79d0233e?q=80&w=600&auto=format&fit=crop',
    ),
    MarketNewsModel(
      title:
          'Tech Giants Unveil Breakthrough AI Infrastructure at Annual Summit',
      source: 'Bloomberg Tech',
      time: '45m ago',
      category: 'Technology',
      imageUrl:
          'https://images.unsplash.com/photo-1526304640581-d334cdbbf45e?q=80&w=600&auto=format&fit=crop',
    ),
    MarketNewsModel(
      title: 'Automotive Sector Sees 15% Growth Amidst Renewable Energy Push',
      source: 'Reuters Business',
      time: '2h ago',
      category: 'Economy',
      imageUrl:
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=600&auto=format&fit=crop',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final indices = ref.watch(marketIndicesProvider);
    final watchlist = ref.watch(watchlistProvider);

    List<MarketIndexModel> filteredList;
    if (_tabController.index == 0) {
      filteredList = indices.where((i) => !i.isGlobal).toList();
    } else if (_tabController.index == 1) {
      filteredList = indices.where((i) => i.isGlobal).toList();
    } else {
      filteredList = indices
          .where((i) => watchlist.contains(i.symbol))
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      filteredList = filteredList
          .where(
            (i) =>
                i.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                i.symbol.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    return Scaffold(
      backgroundColor: _T.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMarketHero(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Live Performance', () {}),
                  const SizedBox(height: 16),
                  _buildInlineSearchBar(),
                  const SizedBox(height: 16),
                  _buildTabs(),
                  const SizedBox(height: 16),
                  _buildIndicesList(filteredList),
                  if (_searchQuery.isEmpty) ...[
                    const SizedBox(height: 32),
                    _buildSectionHeader('Market News', () {}),
                    const SizedBox(height: 16),
                    _buildNewsCarousel(),
                    const SizedBox(height: 32),
                    _buildSectionHeader(
                      'Sector Heatmap',
                      () => context.push('/market-trends'),
                    ),
                    const SizedBox(height: 16),
                    _buildTrendsPreview(),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildAppBar() {
  //   return SliverAppBar(
  //     expandedHeight: 70,
  //     floating: true,
  //     pinned: true,
  //     elevation: 0,
  //     scrolledUnderElevation: 1,
  //     backgroundColor: _T.surface,
  //     surfaceTintColor: Colors.transparent,
  //     flexibleSpace: FlexibleSpaceBar(
  //       titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  //       title: Row(
  //         children: [
  //           Container(
  //             padding: const EdgeInsets.all(6),
  //             decoration: BoxDecoration(
  //               color: _T.primary,
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //             child: const Icon(
  //               CupertinoIcons.graph_square_fill,
  //               color: Colors.white,
  //               size: 16,
  //             ),
  //           ),
  //           const SizedBox(width: 10),
  //           const Text(
  //             'Market Pulse',
  //             style: TextStyle(
  //               color: _T.textPri,
  //               fontWeight: FontWeight.w900,
  //               fontSize: 18,
  //               letterSpacing: -0.5,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildInlineSearchBar() {
    return AnimatedBuilder(
      animation: _searchAnimController,
      builder: (context, _) => Container(
        decoration: BoxDecoration(
          color: _T.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _T.border),
          boxShadow: _searchExpanded
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .08),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              focusNode: _searchFocusNode,
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              onSubmitted: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                prefixIcon: const Icon(
                  CupertinoIcons.search,
                  color: _T.textMuted,
                  size: 18,
                ),
                suffixIcon: _searchExpanded
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: _T.textMuted,
                          size: 18,
                        ),
                        onPressed: _collapseSearch,
                      )
                    : const Icon(
                        CupertinoIcons.mic,
                        color: _T.textMuted,
                        size: 18,
                      ),
                hintText: 'Search stocks, indices, ETFs...',
                hintStyle: const TextStyle(fontSize: 13, color: _T.textMuted),
                border: InputBorder.none,
              ),
              style: const TextStyle(fontSize: 14),
            ),
            if (_searchExpanded)
              SizedBox(
                height: _searchHeightAnim.value - 50,
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  itemCount: _searchSuggestions.length,
                  itemBuilder: (context, index) => ListTile(
                    dense: true,
                    leading: const Icon(
                      Icons.history,
                      size: 16,
                      color: _T.textMuted,
                    ),
                    title: Text(
                      _searchSuggestions[index],
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color.fromARGB(218, 15, 23, 42),
                      ),
                    ),
                    trailing: const Icon(
                      CupertinoIcons.chevron_right,
                      size: 12,
                      color: _T.textMuted,
                    ),
                    onTap: () {
                      setState(() {
                        _searchQuery = _searchSuggestions[index];
                        _searchController.text = _searchSuggestions[index];
                      });
                      _collapseSearch();
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarketHero() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: _T.heroGrad,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _T.textPri.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              CupertinoIcons.chart_bar_fill,
              size: 140,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MARKET SENTIMENT',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                'Optimistic',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(width: 8),
                              _PulseDot(color: _T.success),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'VOLATILITY',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'LOW',
                            style: TextStyle(
                              color: _T.success,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const _SentimentGauge(value: 0.72),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'FEAR',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'NEUTRAL',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'GREED',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Icon(
                      CupertinoIcons.clock,
                      color: Colors.white60,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Indian Markets are OPEN',
                      style: TextStyle(
                        color: _T.success,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'Closes in 2h 14m',
                      style: TextStyle(color: Colors.white60, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _T.border),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: _T.primary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: _T.primary.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        labelColor: Colors.white,
        unselectedLabelColor: _T.textSec,
        labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        dividerColor: Colors.transparent,
        onTap: (index) => setState(() {}),
        tabs: const [
          Tab(text: 'INDIAN'),
          Tab(text: 'GLOBAL'),
          Tab(text: 'WATCHLIST'),
        ],
      ),
    );
  }

  Widget _buildIndicesList(List<MarketIndexModel> list) {
    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60),
          child: Column(
            children: [
              Icon(
                CupertinoIcons.star_slash,
                size: 48,
                color: _T.textMuted.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              const Text(
                'No tracked indices found',
                style: TextStyle(
                  color: _T.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        final isWatched = ref.watch(watchlistProvider).contains(item.symbol);
        return ScrollAnimatedWidget(
          delay: Duration(milliseconds: 50 * index),
          child: _IndexCardPremium(
            item: item,
            isWatched: isWatched,
            onToggle: () =>
                ref.read(watchlistProvider.notifier).toggle(item.symbol),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: _T.textPri,
            letterSpacing: -0.5,
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: const Row(
            children: [
              Text(
                'See all',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _T.primary,
                ),
              ),
              Icon(CupertinoIcons.chevron_right, size: 14, color: _T.primary),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNewsCarousel() {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _news.length,
        itemBuilder: (context, index) => _NewsCardPremium(news: _news[index]),
      ),
    );
  }

  Widget _buildTrendsPreview() {
    final trends = [
      TrendCardModel(
        title: 'IT Sector',
        description: 'Strong earnings rally',
        change: 2.84,
        trend: 'Up',
        icon: '💻',
        color: _T.primary,
      ),
      TrendCardModel(
        title: 'Energy',
        description: 'Oil prices stabilizing',
        change: -1.12,
        trend: 'Down',
        icon: '⚡',
        color: _T.danger,
      ),
      TrendCardModel(
        title: 'Banking',
        description: 'Interest rate impact',
        change: 0.45,
        trend: 'Stable',
        icon: '🏦',
        color: _T.warning,
      ),
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: trends.length,
        itemBuilder: (context, index) =>
            _TrendCardPremium(trend: trends[index]),
      ),
    );
  }
}

// ==================== PREMIUM WIDGETS ====================

class _IndexCardPremium extends StatelessWidget {
  final MarketIndexModel item;
  final bool isWatched;
  final VoidCallback onToggle;

  const _IndexCardPremium({
    required this.item,
    required this.isWatched,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final color = item.isPositive ? _T.success : _T.danger;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _T.border),
        boxShadow: _T.softShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _T.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(item.icon, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: _T.textPri,
                  ),
                ),
                Text(
                  item.symbol,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _T.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 70,
            height: 30,
            child: CustomPaint(
              painter: _SparklinePainter(data: item.sparkline, color: color),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: item.value - 2, end: item.value),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) => Text(
                  value.toStringAsFixed(2),
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: _T.textPri,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${item.isPositive ? '+' : ''}${item.changePercent.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onToggle,
            child: Icon(
              isWatched ? CupertinoIcons.star_fill : CupertinoIcons.star,
              color: isWatched ? _T.warning : _T.textMuted.withOpacity(0.3),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsCardPremium extends StatelessWidget {
  final MarketNewsModel news;
  const _NewsCardPremium({required this.news});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _T.border),
        boxShadow: _T.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                child: Image.network(
                  news.imageUrl,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      color: Colors.black.withOpacity(0.3),
                      child: Text(
                        news.category.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: _T.textPri,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      CupertinoIcons.news,
                      size: 14,
                      color: _T.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        news.source,
                        style: const TextStyle(
                          color: _T.textSec,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      news.time,
                      style: const TextStyle(color: _T.textMuted, fontSize: 11),
                    ),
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

class _TrendCardPremium extends StatelessWidget {
  final TrendCardModel trend;
  const _TrendCardPremium({required this.trend});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _T.border),
        boxShadow: _T.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: trend.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(trend.icon, style: const TextStyle(fontSize: 16)),
              ),
              const Spacer(),
              Text(
                '${trend.change > 0 ? '+' : ''}${trend.change}%',
                style: TextStyle(
                  color: trend.color,
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            trend.title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              color: _T.textPri,
            ),
          ),
          Text(
            trend.description,
            style: const TextStyle(color: _T.textMuted, fontSize: 10),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ==================== PAINTERS ====================

class _SentimentGauge extends StatelessWidget {
  final double value;
  const _SentimentGauge({required this.value});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth;
        return SizedBox(
          height: 12,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 12,
                width: trackWidth,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Container(
                height: 12,
                width: trackWidth * value.clamp(0.0, 1.0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_T.danger, _T.warning, _T.success],
                  ),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: _T.success.withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: (trackWidth * value.clamp(0.0, 1.0) - 6).clamp(
                  0.0,
                  trackWidth - 12,
                ),
                top: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: _T.textPri, width: 2),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==================== MARKET TRENDS SCREEN ====================

class MarketTrendsScreen extends ConsumerWidget {
  const MarketTrendsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final intradayData = [
      MarketDataPointModel(label: '09:15', value: 23200),
      MarketDataPointModel(label: '10:00', value: 23280),
      MarketDataPointModel(label: '11:00', value: 23320),
      MarketDataPointModel(label: '12:00', value: 23290),
      MarketDataPointModel(label: '13:00', value: 23380),
      MarketDataPointModel(label: '14:00', value: 23420),
      MarketDataPointModel(label: '15:30', value: 23456),
    ];

    final sectors = [
      _SectorData('Nifty Bank', '+1.2%', true),
      _SectorData('Nifty IT', '+3.4%', true),
      _SectorData('Nifty Pharma', '-0.5%', false),
      _SectorData('Nifty Auto', '+2.1%', true),
      _SectorData('Nifty FMCG', '+0.3%', true),
      _SectorData('Nifty Metal', '-1.8%', false),
    ];

    return Scaffold(
      backgroundColor: _T.bg,
      appBar: AppBar(
        title: const Text(
          'Sector Performance',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: _T.textPri,
            letterSpacing: -0.5,
          ),
        ),
        elevation: 0,
        backgroundColor: _T.surface,
        leading: IconButton(
          icon: const Icon(
            CupertinoIcons.chevron_left,
            size: 20,
            color: _T.textPri,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LineChartWidget(
              data: intradayData,
              title: 'NIFTY 50 — Intraday',
              lineColor: _T.primary,
            ),
            const SizedBox(height: 32),
            const Text(
              'Sectoral Breakdown',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: _T.textPri,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 16),
            ...sectors.map((s) => _SectorItem(sector: s)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SectorData {
  final String name;
  final String change;
  final bool isUp;
  _SectorData(this.name, this.change, this.isUp);
}

class _SectorItem extends StatelessWidget {
  final _SectorData sector;
  const _SectorItem({required this.sector});

  @override
  Widget build(BuildContext context) {
    final color = sector.isUp ? _T.success : _T.danger;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _T.border),
        boxShadow: _T.softShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            sector.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: _T.textPri,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  sector.isUp
                      ? CupertinoIcons.arrow_up_right
                      : CupertinoIcons.arrow_down_right,
                  size: 11,
                  color: color,
                ),
                const SizedBox(width: 4),
                Text(
                  sector.change,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== CHART WIDGET ====================

class _LineChartWidget extends StatelessWidget {
  final List<MarketDataPointModel> data;
  final String title;
  final Color lineColor;

  const _LineChartWidget({
    required this.data,
    required this.title,
    required this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final minVal = data.map((e) => e.value).reduce((a, b) => a < b ? a : b);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _T.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _T.border),
        boxShadow: _T.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: _T.textSec,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _T.successLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '+1.09%',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: _T.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${data.last.value.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: _T.textPri,
              letterSpacing: -1,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: CustomPaint(
              painter: _ChartPainter(
                data: data,
                color: lineColor,
                maxValue: maxVal,
                minValue: minVal,
              ),
              size: const Size(double.infinity, 180),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: data
                .map(
                  (d) => Text(
                    d.label,
                    style: const TextStyle(
                      fontSize: 9,
                      color: _T.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<MarketDataPointModel> data;
  final Color color;
  final double maxValue;
  final double minValue;

  _ChartPainter({
    required this.data,
    required this.color,
    required this.maxValue,
    required this.minValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final range = maxValue - minValue;
    if (range == 0) return;

    // Grid lines
    final gridPaint = Paint()
      ..color = _T.border
      ..strokeWidth = 1;

    for (int i = 0; i <= 2; i++) {
      final y = size.height * (i / 2);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Build path
    final path = Path();
    final points = <Offset>[];

    for (var i = 0; i < data.length; i++) {
      final x = (size.width / (data.length - 1)) * i;
      final y =
          size.height - ((data[i].value - minValue) / range * size.height);
      points.add(Offset(x, y));
    }

    // Smooth bezier curve
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 0; i < points.length - 1; i++) {
      final cp1 = Offset((points[i].dx + points[i + 1].dx) / 2, points[i].dy);
      final cp2 = Offset(
        (points[i].dx + points[i + 1].dx) / 2,
        points[i + 1].dy,
      );
      path.cubicTo(
        cp1.dx,
        cp1.dy,
        cp2.dx,
        cp2.dy,
        points[i + 1].dx,
        points[i + 1].dy,
      );
    }

    // Gradient fill
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.15), color.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    // Glow effect
    final glowPaint = Paint()
      ..color = color.withOpacity(0.3)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawPath(path, glowPaint);

    // Main Line
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, linePaint);

    // Last point indicator
    final lastPt = points.last;
    canvas.drawCircle(lastPt, 6, Paint()..color = Colors.white);
    canvas.drawCircle(lastPt, 4, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) => true;
}

class _SparklinePainter extends CustomPainter {
  final List<double>? data;
  final Color color;

  _SparklinePainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final pts = data;
    if (pts == null || pts.length < 2) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final max = pts.reduce((a, b) => a > b ? a : b);
    final min = pts.reduce((a, b) => a < b ? a : b);
    final range = max - min;

    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = (size.width / (pts.length - 1)) * i;
      final y =
          size.height -
          ((pts[i] - min) / (range == 0 ? 1 : range) * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SparklinePainter oldDelegate) =>
      oldDelegate.data != data || oldDelegate.color != color;
}

class _PulseDot extends StatefulWidget {
  final Color color;
  const _PulseDot({required this.color});

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _animation = Tween<double>(begin: 1, end: 1.8).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) => Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 8 * _animation.value,
            height: 8 * _animation.value,
            decoration: BoxDecoration(
              color: widget.color.withOpacity(1 - (_animation.value - 1) / 0.8),
              shape: BoxShape.circle,
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
