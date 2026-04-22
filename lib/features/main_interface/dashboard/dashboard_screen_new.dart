import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/utils/animation_utils.dart';

class DashboardScreenNew extends ConsumerWidget {
  const DashboardScreenNew();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              // Hero Balance Section
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 50),
                child: _HeroBalanceSection(),
              ),

              const SizedBox(height: 20),

              // Quick Actions
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 100),
                child: _QuickActionsRow(),
              ),

              const SizedBox(height: 24),

              // Spending Summary
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 150),
                child: _SpendingSummaryCard(),
              ),

              const SizedBox(height: 24),

              // Card Showcase
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 200),
                child: _CardShowcase(),
              ),

              const SizedBox(height: 24),

              // Recent Transactions
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 250),
                child: _RecentTransactions(),
              ),

              const SizedBox(height: 24),

              // Scheduled Payments
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 300),
                child: _ScheduledPayments(),
              ),

              const SizedBox(height: 32),
            ]),
          ),
        ],
      ),
    );
  }
}

// ─── Hero Balance Section ────────────────────────────────────────────────────

class _HeroBalanceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0052A3), Color(0xFF0066CC), Color(0xFF1A7FE0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Net Worth',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.75),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.arrow_up_right,
                      size: 11,
                      color: Color(0xFF6EE7B7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+2.4% this month',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            '₹45,67,290.49',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _BalancePill(
                label: 'Savings',
                value: '₹12.4L',
                color: const Color(0xFF6EE7B7),
              ),
              const SizedBox(width: 10),
              _BalancePill(
                label: 'Investments',
                value: '₹28.1L',
                color: const Color(0xFFFCD34D),
              ),
              const SizedBox(width: 10),
              _BalancePill(
                label: 'FDs',
                value: '₹5.1L',
                color: const Color(0xFFA78BFA),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BalancePill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _BalancePill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.white.withOpacity(0.65),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Quick Actions ────────────────────────────────────────────────────────────

class _QuickActionsRow extends StatelessWidget {
  static const _actions = [
    {'icon': CupertinoIcons.arrow_up_right_circle, 'label': 'Send'},
    {'icon': CupertinoIcons.arrow_down_left_circle, 'label': 'Receive'},
    {'icon': CupertinoIcons.arrow_2_squarepath, 'label': 'Exchange'},
    {'icon': CupertinoIcons.doc_text, 'label': 'Pay Bill'},
    {'icon': CupertinoIcons.ellipsis_circle, 'label': 'More'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _actions.map((a) {
          return AnimatedInteractiveButton(
            onPressed: () {},
            scaleDown: 0.88,
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    a['icon'] as IconData,
                    color: AppTheme.primaryColor,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  a['label'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey700,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Spending Summary ─────────────────────────────────────────────────────────

class _SpendingSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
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
                Text(
                  'June 2025',
                  style: TextStyle(fontSize: 12, color: AppTheme.grey500),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spent',
                        style: TextStyle(fontSize: 11, color: AppTheme.grey500),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '₹38,450',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.grey900,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 1, height: 40, color: AppTheme.grey200),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Budget',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.grey500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '₹55,000',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.grey900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: 0.70,
                minHeight: 8,
                backgroundColor: AppTheme.grey100,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '70% of budget used',
                  style: TextStyle(fontSize: 11, color: AppTheme.grey500),
                ),
                Text(
                  '₹16,550 left',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.successColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _CategoryDot(
                  color: const Color(0xFF6366F1),
                  label: 'Food',
                  pct: '28%',
                ),
                const SizedBox(width: 12),
                _CategoryDot(
                  color: const Color(0xFF0EA5E9),
                  label: 'Transport',
                  pct: '18%',
                ),
                const SizedBox(width: 12),
                _CategoryDot(
                  color: const Color(0xFFF59E0B),
                  label: 'Shopping',
                  pct: '24%',
                ),
                const SizedBox(width: 12),
                _CategoryDot(
                  color: AppTheme.grey400,
                  label: 'Others',
                  pct: '30%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryDot extends StatelessWidget {
  final Color color;
  final String label;
  final String pct;
  const _CategoryDot({
    required this.color,
    required this.label,
    required this.pct,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          '$label $pct',
          style: const TextStyle(fontSize: 10, color: AppTheme.grey600),
        ),
      ],
    );
  }
}

// ─── Card Showcase ────────────────────────────────────────────────────────────

class _CardShowcase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Cards',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _CreditCard(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0052A3), Color(0xFF1A7FE0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                last4: '8934',
                name: 'Sajibur Rahman',
                expiry: '09/28',
                type: 'Visa',
              ),
              const SizedBox(width: 12),
              _CreditCard(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1F2937), Color(0xFF374151)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                last4: '2241',
                name: 'Sajibur Rahman',
                expiry: '03/27',
                type: 'Mastercard',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CreditCard extends StatelessWidget {
  final LinearGradient gradient;
  final String last4;
  final String name;
  final String expiry;
  final String type;

  const _CreditCard({
    required this.gradient,
    required this.last4,
    required this.name,
    required this.expiry,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WealthVault',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
              // Chip icon
              Container(
                width: 28,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color(0xFFFCD34D).withOpacity(0.8),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
          Text(
            '•••• •••• •••• $last4',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CARDHOLDER',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.white.withOpacity(0.6),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'EXPIRES',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.white.withOpacity(0.6),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    expiry,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                type,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Recent Transactions ──────────────────────────────────────────────────────

class _RecentTransactions extends StatelessWidget {
  static const _txns = [
    {
      'name': 'Netflix',
      'cat': 'Entertainment',
      'amount': '-₹649',
      'icon': '🎬',
      'color': 0xFFEF4444,
      'time': '2h ago',
    },
    {
      'name': 'Salary Credit',
      'cat': 'Income',
      'amount': '+₹85,000',
      'icon': '💼',
      'color': 0xFF10B981,
      'time': 'Yesterday',
    },
    {
      'name': 'Swiggy',
      'cat': 'Food & Dining',
      'amount': '-₹342',
      'icon': '🍔',
      'color': 0xFFF97316,
      'time': 'Yesterday',
    },
    {
      'name': 'Amazon',
      'cat': 'Shopping',
      'amount': '-₹2,499',
      'icon': '🛒',
      'color': 0xFF6366F1,
      'time': '2 days ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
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
              children: List.generate(_txns.length, (i) {
                final t = _txns[i];
                final isIncome = (t['amount'] as String).startsWith('+');
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Color(t['color'] as int).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                t['icon'] as String,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t['name'] as String,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.grey900,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${t['cat']}  ·  ${t['time']}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.grey500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            t['amount'] as String,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isIncome
                                  ? AppTheme.successColor
                                  : AppTheme.grey900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i < _txns.length - 1)
                      Divider(
                        height: 1,
                        indent: 72,
                        endIndent: 16,
                        color: AppTheme.grey100,
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Scheduled Payments ───────────────────────────────────────────────────────

class _ScheduledPayments extends StatelessWidget {
  static const _payments = [
    {
      'name': 'Spotify',
      'icon': '🎵',
      'amount': '₹119/mo',
      'date': 'Jun 28',
      'color': 0xFF1DB954,
    },
    {
      'name': 'Netflix',
      'icon': '🎬',
      'amount': '₹649/mo',
      'date': 'Jul 1',
      'color': 0xFFE50914,
    },
    {
      'name': 'Electricity',
      'icon': '⚡',
      'amount': '₹1,200',
      'date': 'Jul 5',
      'color': 0xFFF59E0B,
    },
    {
      'name': 'Internet',
      'icon': '🌐',
      'amount': '₹999/mo',
      'date': 'Jul 7',
      'color': 0xFF6366F1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Upcoming Payments',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: _payments.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final p = _payments[i];
                return Container(
                  width: 100,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(p['color'] as int).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            p['icon'] as String,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p['name'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey900,
                            ),
                          ),
                          Text(
                            p['amount'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.grey500,
                            ),
                          ),
                          Text(
                            p['date'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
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
