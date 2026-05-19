import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/utils/animation_utils.dart';
import 'package:WealthVault/features/wealth_management/assets/presentation/providers/assets_providers.dart';
import 'package:WealthVault/features/wealth_management/budgets/presentation/providers/budgets_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              _HeroBalanceSection(),
              const SizedBox(height: 20),
              _QuickActionsRow(),
              const SizedBox(height: 24),
              _SpendingSummaryCard(),
              const SizedBox(height: 24),
              _CardShowcase(),
              const SizedBox(height: 24),
              _RecentTransactions(),
              const SizedBox(height: 24),
              _ScheduledPayments(),
              const SizedBox(height: 32),
            ]),
          ),
        ],
      ),
    );
  }
}

// ─── Hero Balance Section ────────────────────────────────────────────────────

class _HeroBalanceSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final netWorthAsync = ref.watch(netWorthSummaryProvider);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: netWorthAsync.when(
        loading: () => const SizedBox(
          height: 120,
          child: Center(
            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
          ),
        ),
        error: (_, e) => _HeroFallback(
          onRetry: () => ref.invalidate(netWorthSummaryProvider),
        ),
        data: (summary) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Net Worth',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.75),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () => context.push(AssetsRoutes.assets),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'View Assets',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              _formatCurrency(summary.totalNetWorth),
              style: const TextStyle(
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
                  label: 'Liquid Cash',
                  value: _formatCurrencyShort(summary.liquidCash),
                ),
                const SizedBox(width: 10),
                _BalancePill(
                  label: 'Investments',
                  value: _formatCurrencyShort(summary.investments),
                ),
                const SizedBox(width: 10),
                _BalancePill(
                  label: 'Physical',
                  value: _formatCurrencyShort(summary.physicalAssets),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroFallback extends StatelessWidget {
  final VoidCallback onRetry;
  const _HeroFallback({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Total Net Worth',
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withValues(alpha: 0.75),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '—',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onRetry,
          child: Text(
            'Tap to retry',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.7),
              decoration: TextDecoration.underline,
              decorationColor: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}

class _BalancePill extends StatelessWidget {
  final String label;
  final String value;

  const _BalancePill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: Colors.white.withValues(alpha: 0.65),
                fontWeight: FontWeight.w500,
              ),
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

class _QuickActionsRow extends StatefulWidget {
  @override
  State<_QuickActionsRow> createState() => _QuickActionsRowState();
}

class _QuickActionsRowState extends State<_QuickActionsRow>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;

  static const _primaryActions = [
    {
      'icon': CupertinoIcons.arrow_up_right_circle,
      'label': 'Send',
      'route': MainRoutes.accounts,
    },
    {
      'icon': CupertinoIcons.arrow_down_left_circle,
      'label': 'Receive',
      'route': MainRoutes.accounts,
    },
    {
      'icon': CupertinoIcons.arrow_2_squarepath,
      'label': 'Exchange',
      'route': MainRoutes.accounts,
    },
    {
      'icon': CupertinoIcons.doc_text,
      'label': 'Pay Bill',
      'route': MainRoutes.accounts,
    },
  ];

  static const _moreActions = [
    {'icon': CupertinoIcons.flag, 'label': 'Goals', 'route': GoalsRoutes.goals},
    {
      'icon': CupertinoIcons.chart_pie,
      'label': 'Portfolio',
      'route': PortfolioRoutes.portfolio,
    },
    {
      'icon': CupertinoIcons.bolt_circle,
      'label': 'Activities',
      'route': WealthActionsRoutes.activities,
    },
    {
      'icon': CupertinoIcons.chart_bar,
      'label': 'Stock Analytics',
      'route': MarketsRoutes.stocks,
    },
    // {
    //   'icon': CupertinoIcons.chart_bar,
    //   'label': 'Trends',
    //   'route': HabitsTrendsRoutes.spendingTrends,
    // },
    // {'icon': CupertinoIcons.bell, 'label': 'Alerts', 'route': AlertsRoutes.alerts},
    // {
    //   'icon': CupertinoIcons.building_2_fill,
    //   'label': 'Deposits',
    //   'route': BankingRoutes.deposits,
    // },
    // {'icon': CupertinoIcons.creditcard, 'label': 'Cards', 'route': BankingRoutes.cards},
    // {'icon': CupertinoIcons.person_crop_circle, 'label': 'Profile', 'route': MainRoutes.profile},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _controller.forward() : _controller.reverse();
  }

  Widget _actionItem(
    BuildContext context,
    IconData icon,
    String label,
    String route,
  ) {
    return Flexible(
      child: AnimatedInteractiveButton(
        onPressed: () => context.go(route),
        scaleDown: 0.88,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(icon, color: AppTheme.primaryColor, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ..._primaryActions.map(
                (a) => _actionItem(
                  context,
                  a['icon'] as IconData,
                  a['label'] as String,
                  a['route'] as String,
                ),
              ),
              Flexible(
                child: AnimatedInteractiveButton(
                  onPressed: _toggle,
                  scaleDown: 0.88,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 4,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: _expanded
                              ? AppTheme.primaryColor.withValues(alpha: 0.1)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: AnimatedRotation(
                          turns: _expanded ? 0.125 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(
                            CupertinoIcons.ellipsis_circle,
                            color: AppTheme.primaryColor,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _expanded ? 'Less' : 'More',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizeTransition(
            sizeFactor: _fadeAnim,
            axisAlignment: -1,
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: GridView.count(
                  crossAxisCount: 5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.75,
                  children: _moreActions
                      .map(
                        (a) => _actionItem(
                          context,
                          a['icon'] as IconData,
                          a['label'] as String,
                          a['route'] as String,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Spending Summary ─────────────────────────────────────────────────────────

class _SpendingSummaryCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: budgetsAsync.when(
        loading: () => _SpendingCardShell(
          child: const SizedBox(
            height: 60,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
        ),
        error: (_, e) => _SpendingCardShell(
          child: Row(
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
              TextButton(
                onPressed: () => ref.invalidate(budgetsProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (budgets) {
          if (budgets.isEmpty) {
            return _SpendingCardShell(
              child: Row(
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
                  TextButton(
                    onPressed: () => context.push(BudgetsRoutes.setBudget),
                    child: const Text('Set Budget'),
                  ),
                ],
              ),
            );
          }

          final totalSpent =
              budgets.fold<double>(0, (s, b) => s + b.currentSpent);
          final totalLimit =
              budgets.fold<double>(0, (s, b) => s + b.amountLimit);
          final totalRemaining = totalLimit - totalSpent;
          final pct = totalLimit > 0
              ? (totalSpent / totalLimit).clamp(0.0, 1.0)
              : 0.0;
          final barColor = pct >= 1.0
              ? AppTheme.dangerColor
              : pct >= 0.8
                  ? AppTheme.warningColor
                  : AppTheme.primaryColor;
          final dotColors = [
            AppTheme.primaryColor,
            AppTheme.primaryLight,
            AppTheme.primaryDark,
            AppTheme.grey400,
          ];
          final topBudgets = budgets.take(4).toList();

          return _SpendingCardShell(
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
                    GestureDetector(
                      onTap: () => context.push(BudgetsRoutes.budgets),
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
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Spent',
                              style: TextStyle(
                                  fontSize: 11, color: AppTheme.grey500)),
                          const SizedBox(height: 4),
                          Text(
                            _formatCurrency(totalSpent),
                            style: const TextStyle(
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
                            const Text('Budget',
                                style: TextStyle(
                                    fontSize: 11, color: AppTheme.grey500)),
                            const SizedBox(height: 4),
                            Text(
                              _formatCurrency(totalLimit),
                              style: const TextStyle(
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
                    value: pct,
                    minHeight: 8,
                    backgroundColor: AppTheme.grey100,
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${(pct * 100).toStringAsFixed(0)}% of budget used',
                      style: const TextStyle(
                          fontSize: 11, color: AppTheme.grey500),
                    ),
                    Text(
                      totalRemaining >= 0
                          ? '${_formatCurrency(totalRemaining)} left'
                          : '${_formatCurrency(totalRemaining.abs())} over',
                      style: TextStyle(
                        fontSize: 11,
                        color: totalRemaining >= 0
                            ? AppTheme.successColor
                            : AppTheme.dangerColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: topBudgets.asMap().entries.map((e) {
                    final b = e.value;
                    final pctStr = totalSpent > 0
                        ? '${(b.currentSpent / totalSpent * 100).toStringAsFixed(0)}%'
                        : '0%';
                    return _CategoryDot(
                      color: dotColors[e.key % dotColors.length],
                      label: _capitalize(b.category),
                      pct: pctStr,
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SpendingCardShell extends StatelessWidget {
  final Widget child;
  const _SpendingCardShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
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
      mainAxisSize: MainAxisSize.min,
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

// ─── Helpers ─────────────────────────────────────────────────────────────────

String _formatCurrency(double amount) {
  if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(2)}Cr';
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String _formatCurrencyShort(double amount) {
  if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(1)}Cr';
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(0)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();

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
                onPressed: () => context.go('/accounts/cards'),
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
                gradient: AppTheme.primaryGradient,
                last4: '8934',
                name: 'Nidhi Singh',
                expiry: '09/28',
                type: 'Visa',
              ),
              const SizedBox(width: 12),
              _CreditCard(
                gradient: const LinearGradient(
                  colors: [Color(0xFF388E3C), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                last4: '2241',
                name: 'Nidhi Singh',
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
            color: Colors.black.withValues(alpha: 0.15),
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
                  color: Colors.white.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                width: 28,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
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
                      color: Colors.white.withValues(alpha: 0.6),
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
                      color: Colors.white.withValues(alpha: 0.6),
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
      'isIncome': false,
      'time': '2h ago',
    },
    {
      'name': 'Salary Credit',
      'cat': 'Income',
      'amount': '+₹85,000',
      'icon': '💼',
      'isIncome': true,
      'time': 'Yesterday',
    },
    {
      'name': 'Swiggy',
      'cat': 'Food & Dining',
      'amount': '-₹342',
      'icon': '🍔',
      'isIncome': false,
      'time': 'Yesterday',
    },
    {
      'name': 'Amazon',
      'cat': 'Shopping',
      'amount': '-₹2,499',
      'icon': '🛒',
      'isIncome': false,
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
                onPressed: () => context.go(MainRoutes.accounts),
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
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: List.generate(_txns.length, (i) {
                final t = _txns[i];
                final isIncome = t['isIncome'] as bool;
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
                              color: AppTheme.grey100,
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
    {'name': 'Spotify', 'icon': '🎵', 'amount': '₹119/mo', 'date': 'Jun 28'},
    {'name': 'Netflix', 'icon': '🎬', 'amount': '₹649/mo', 'date': 'Jul 1'},
    {'name': 'Electricity', 'icon': '⚡', 'amount': '₹1,200', 'date': 'Jul 5'},
    {'name': 'Internet', 'icon': '🌐', 'amount': '₹999/mo', 'date': 'Jul 7'},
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
                onPressed: () => context.go(MainRoutes.accounts),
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
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: _payments.length,
              separatorBuilder: (_, i) => const SizedBox(width: 10),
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
                        color: Colors.black.withValues(alpha: 0.05),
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
                          color: AppTheme.grey100,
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
