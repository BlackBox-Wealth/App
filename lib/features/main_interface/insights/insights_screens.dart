import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

// ─── Models ───────────────────────────────────────────────────────────────────

class InsightModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  final double impact;
  final String category;
  final String action;

  const InsightModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.impact,
    required this.category,
    required this.action,
  });
}

class SpendingTrendModel {
  final String month;
  final double amount;
  const SpendingTrendModel({required this.month, required this.amount});
}

// ─── Mock Data ────────────────────────────────────────────────────────────────

class _MockData {
  static const insights = [
    InsightModel(
      id: '1',
      icon: '💰',
      category: 'Opportunity',
      impact: 0.8,
      title: 'Optimize FD Allocation',
      description:
          'Your savings account has ₹2.5L idle. FDs can earn 6.5%+ p.a. — that\'s ₹16,250 extra annually.',
      action: 'View FD Plans',
    ),
    InsightModel(
      id: '2',
      icon: '🍽️',
      category: 'Recommendation',
      impact: -0.6,
      title: 'Reduce Dining Expenses',
      description:
          'Dining is 23% above your peer average. Meal planning could save ₹12,000/month.',
      action: 'View Breakdown',
    ),
    InsightModel(
      id: '3',
      icon: '✈️',
      category: 'Opportunity',
      impact: 0.7,
      title: 'Vacation Goal On Track',
      description:
          'Your vacation goal is 68% complete and on pace for the target date. Keep it up!',
      action: 'View Goal',
    ),
    InsightModel(
      id: '4',
      icon: '⚠️',
      category: 'Warning',
      impact: -0.8,
      title: 'Emergency Fund Gap',
      description:
          'Your emergency fund covers only 3.2 months. The recommended minimum is 6 months.',
      action: 'Set Goal',
    ),
    InsightModel(
      id: '5',
      icon: '📊',
      category: 'Opportunity',
      impact: 0.9,
      title: 'Tax Saving Opportunity',
      description:
          'Invest ₹1.5L in ELSS before March to save up to ₹46,800 in taxes this fiscal year.',
      action: 'Explore Options',
    ),
  ];

  static const spendingTrends = [
    SpendingTrendModel(month: 'Jan', amount: 45000),
    SpendingTrendModel(month: 'Feb', amount: 52000),
    SpendingTrendModel(month: 'Mar', amount: 48000),
    SpendingTrendModel(month: 'Apr', amount: 61000),
    SpendingTrendModel(month: 'May', amount: 58000),
    SpendingTrendModel(month: 'Jun', amount: 38450),
  ];

  static const categories = [
    ('Groceries & Dining', 0.28, Color(0xFF10B981)),
    ('Transportation', 0.18, Color(0xFF0EA5E9)),
    ('Entertainment', 0.15, Color(0xFF8B5CF6)),
    ('Utilities', 0.12, Color(0xFFF59E0B)),
    ('Shopping', 0.14, Color(0xFFEF4444)),
    ('Others', 0.13, Color(0xFF9CA3AF)),
  ];
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: Colors.white,
            child: const TabBar(
              tabs: [
                Tab(text: 'Insights'),
                Tab(text: 'Trends'),
                Tab(text: 'Health'),
              ],
              labelColor: AppTheme.primaryColor,
              unselectedLabelColor: AppTheme.grey500,
              indicatorColor: AppTheme.primaryColor,
              indicatorWeight: 3,
              labelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              unselectedLabelStyle: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [_InsightsTab(), _TrendsTab(), _HealthTab()],
        ),
      ),
    );
  }
}

// ─── Insights Tab ─────────────────────────────────────────────────────────────

class _InsightsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendationsAsync = ref.watch(mlRecommendationsProvider);
    return recommendationsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => _InsightsTabContent(insights: _MockData.insights),
      data: (raw) {
        final insights = _parseInsights(raw);
        return _InsightsTabContent(
          insights: insights.isNotEmpty ? insights : _MockData.insights,
        );
      },
    );
  }

  List<InsightModel> _parseInsights(dynamic raw) {
    try {
      if (raw is List) {
        return raw.asMap().entries.map((e) {
          final item = e.value;
          if (item is Map) {
            return InsightModel(
              id: item['id']?.toString() ?? e.key.toString(),
              title: item['title']?.toString() ?? item['recommendation']?.toString() ?? 'Insight',
              description: item['description']?.toString() ?? item['details']?.toString() ?? '',
              icon: item['icon']?.toString() ?? '💡',
              impact: (item['impact'] as num?)?.toDouble() ?? 0.7,
              category: item['category']?.toString() ?? 'Opportunity',
              action: item['action']?.toString() ?? 'View Details',
            );
          }
          return InsightModel(
            id: e.key.toString(), title: item.toString(),
            description: '', icon: '💡', impact: 0.7,
            category: 'Opportunity', action: 'View Details',
          );
        }).toList();
      }
      if (raw is Map) {
        final list = raw['recommendations'] ?? raw['insights'] ?? raw['data'];
        if (list is List) return _parseInsights(list);
      }
    } catch (_) {}
    return [];
  }
}

class _InsightsTabContent extends StatelessWidget {
  final List<InsightModel> insights;
  const _InsightsTabContent({required this.insights});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0052A3), Color(0xFF1A7FE0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Center(
                    child: Text('🤖', style: TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI-Powered Insights',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${insights.length} personalised recommendations for you',
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Top Recommendations',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 12),
          ...insights.map((i) => _InsightCard(insight: i)),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final InsightModel insight;
  const _InsightCard({required this.insight});

  @override
  Widget build(BuildContext context) {
    final (bgColor, borderColor, accentColor) = switch (insight.category) {
      'Warning' => (
        const Color(0xFFFFF1F2),
        const Color(0xFFFECACA),
        AppTheme.dangerColor,
      ),
      'Recommendation' => (
        const Color(0xFFFFFBEB),
        const Color(0xFFFDE68A),
        AppTheme.warningColor,
      ),
      _ => (
        const Color(0xFFF0F9FF),
        const Color(0xFFBAE6FD),
        AppTheme.primaryColor,
      ),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(insight.icon, style: const TextStyle(fontSize: 26)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      insight.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        insight.category,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Impact ring
              _ImpactRing(impact: insight.impact),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            insight.description,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.grey700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${insight.title}: ${insight.action}')),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: accentColor.withOpacity(0.3)),
              ),
              child: Text(
                insight.action,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactRing extends StatelessWidget {
  final double impact;
  const _ImpactRing({required this.impact});

  @override
  Widget build(BuildContext context) {
    final isPositive = impact > 0;
    final color = isPositive ? AppTheme.successColor : AppTheme.dangerColor;
    return SizedBox(
      width: 44,
      height: 44,
      child: CustomPaint(
        painter: _RingPainter(value: impact.abs(), color: color),
        child: Center(
          child: Text(
            '${(impact.abs() * 100).toStringAsFixed(0)}%',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double value;
  final Color color;
  const _RingPainter({required this.value, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;
    final bgPaint = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;
    final fgPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value;
}

// ─── Trends Tab ───────────────────────────────────────────────────────────────

class _TrendsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spendingAsync = ref.watch(mlSpendingInsightsProvider);
    return spendingAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => _TrendsTabContent(data: _MockData.spendingTrends, categories: _MockData.categories),
      data: (raw) => _TrendsTabContent(
        data: _parseTrends(raw),
        categories: _parseCategories(raw),
      ),
    );
  }

  List<SpendingTrendModel> _parseTrends(dynamic raw) {
    try {
      List? list;
      if (raw is Map) list = raw['monthly_spending'] ?? raw['trends'] ?? raw['spending_trends'];
      if (raw is List) list = raw;
      if (list != null) {
        return list.map((e) => SpendingTrendModel(
          month: e['month']?.toString() ?? '',
          amount: (e['amount'] as num?)?.toDouble() ?? 0,
        )).toList();
      }
    } catch (_) {}
    return _MockData.spendingTrends;
  }

  List<(String, double, Color)> _parseCategories(dynamic raw) {
    try {
      List? list;
      if (raw is Map) list = raw['categories'] ?? raw['category_breakdown'];
      if (list != null) {
        final colors = [Color(0xFF10B981), Color(0xFF0EA5E9), Color(0xFF8B5CF6),
                        Color(0xFFF59E0B), Color(0xFFEF4444), Color(0xFF9CA3AF)];
        return list.asMap().entries.map((e) => (
          e.value['category']?.toString() ?? e.value['name']?.toString() ?? 'Other',
          (e.value['percentage'] as num?)?.toDouble() ?? (e.value['amount'] as num?)?.toDouble() ?? 0.1,
          colors[e.key % colors.length],
        )).toList();
      }
    } catch (_) {}
    return _MockData.categories;
  }
}

class _TrendsTabContent extends StatelessWidget {
  final List<SpendingTrendModel> data;
  final List<(String, double, Color)> categories;
  const _TrendsTabContent({required this.data, required this.categories});

  @override
  Widget build(BuildContext context) {
    final maxVal = data.fold<double>(0, (m, d) => d.amount > m ? d.amount : m);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bar chart card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Monthly Spending',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '2025',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Avg ₹${(data.fold<double>(0, (s, d) => s + d.amount) / data.length / 1000).toStringAsFixed(1)}K/month',
                  style: const TextStyle(fontSize: 12, color: AppTheme.grey500),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: data.map((item) {
                      final isLatest = item == data.last;
                      final barH = (item.amount / maxVal) * 130;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (isLatest)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              margin: const EdgeInsets.only(bottom: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '₹${(item.amount / 1000).toStringAsFixed(0)}K',
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            width: 28,
                            height: barH,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isLatest
                                    ? [
                                        AppTheme.primaryColor,
                                        AppTheme.primaryLight,
                                      ]
                                    : [AppTheme.grey300, AppTheme.grey200],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(6),
                                topRight: Radius.circular(6),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.month,
                            style: TextStyle(
                              fontSize: 10,
                              color: isLatest
                                  ? AppTheme.primaryColor
                                  : AppTheme.grey500,
                              fontWeight: isLatest
                                  ? FontWeight.w700
                                  : FontWeight.w400,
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

          const SizedBox(height: 20),

          // Trend insight banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.successColor.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.successColor.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Text('📉', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'June spending is ₹19,550 lower than April peak. Great progress on your budget!',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.grey700,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Category breakdown
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Category Breakdown',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 16),
                ...categories.map(
                  (c) => _CategoryRow(label: c.$1, pct: c.$2, color: c.$3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final String label;
  final double pct;
  final Color color;
  const _CategoryRow({
    required this.label,
    required this.pct,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppTheme.grey700),
            ),
          ),
          Text(
            '${(pct * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 80,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 6,
                backgroundColor: AppTheme.grey100,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Health Tab ───────────────────────────────────────────────────────────────

class _HealthTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountAsync = ref.watch(mlAccountInsightsProvider);
    return accountAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => _HealthTabContent(scores: _defaultScores, summary: null),
      data: (raw) => _HealthTabContent(
        scores: _parseScores(raw),
        summary: _parseSummary(raw),
      ),
    );
  }

  static const _defaultScores = [
    (title: 'Overall Health', score: 72, desc: 'Good — savings rate above average', color: Color(0xFF10B981)),
    (title: 'Emergency Fund', score: 45, desc: 'Moderate — covers 3.2 of 6 months', color: Color(0xFFF59E0B)),
    (title: 'Investment Mix', score: 58, desc: 'Fair — consider more diversification', color: Color(0xFF6366F1)),
    (title: 'Debt Health', score: 88, desc: 'Excellent — low debt-to-income ratio', color: Color(0xFF0EA5E9)),
  ];

  List<({String title, int score, String desc, Color color})> _parseScores(dynamic raw) {
    try {
      List? list;
      if (raw is Map) list = raw['scores'] ?? raw['health_scores'] ?? raw['breakdown'];
      if (list != null) {
        final colors = [Color(0xFF10B981), Color(0xFFF59E0B), Color(0xFF6366F1), Color(0xFF0EA5E9)];
        return list.asMap().entries.map((e) => (
          title: e.value['title']?.toString() ?? e.value['category']?.toString() ?? 'Score',
          score: (e.value['score'] as num?)?.toInt() ?? 50,
          desc: e.value['description']?.toString() ?? e.value['desc']?.toString() ?? '',
          color: colors[e.key % colors.length],
        )).toList();
      }
    } catch (_) {}
    return _defaultScores;
  }

  String? _parseSummary(dynamic raw) {
    if (raw is Map) return raw['summary']?.toString() ?? raw['next_steps']?.toString();
    return null;
  }
}

class _HealthTabContent extends StatelessWidget {
  final List<({String title, int score, String desc, Color color})> scores;
  final String? summary;
  const _HealthTabContent({required this.scores, this.summary});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Overall score hero
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0052A3), Color(0xFF1A7FE0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CustomPaint(
                    painter: _ScoreRingPainter(
                      value: 0.72,
                      color: const Color(0xFF6EE7B7),
                    ),
                    child: const Center(
                      child: Text(
                        '72',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Financial Health Score',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Good standing — 3 areas need attention',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          _ScorePill(label: 'Good', color: Color(0xFF6EE7B7)),
                          SizedBox(width: 8),
                          _ScorePill(
                            label: 'Top 35%',
                            color: Color(0xFFFCD34D),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Score Breakdown',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 12),

          ...scores.map(
            (s) => _ScoreCard(
              title: s.title,
              score: s.score,
              desc: s.desc,
              color: s.color,
            ),
          ),

          const SizedBox(height: 8),

          // Next steps
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFBAE6FD)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('🎯', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Next Steps',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        summary ?? 'Build your emergency fund to 6 months and set up a monthly SIP to improve your investment score.',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey700,
                          height: 1.5,
                        ),
                      ),
                    ],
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

class _ScorePill extends StatelessWidget {
  final String label;
  final Color color;
  const _ScorePill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final String title;
  final int score;
  final String desc;
  final Color color;
  const _ScoreCard({
    required this.title,
    required this.score,
    required this.desc,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: CustomPaint(
              painter: _ScoreRingPainter(value: score / 100, color: color),
              child: Center(
                child: Text(
                  '$score',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  desc,
                  style: const TextStyle(fontSize: 11, color: AppTheme.grey500),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: score / 100,
                    minHeight: 5,
                    backgroundColor: AppTheme.grey100,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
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

class _ScoreRingPainter extends CustomPainter {
  final double value;
  final Color color;
  const _ScoreRingPainter({required this.value, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 5;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color.withOpacity(0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ScoreRingPainter old) => old.value != value;
}
