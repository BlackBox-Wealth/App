import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/animation_utils.dart';
import 'package:secure_wealth_guardian/core/utils/responsive_layout.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';
import 'package:secure_wealth_guardian/shared/models/transaction_model.dart';

// ==================== MOCK DATA ====================

class _MockDashboardData {
  static double netWorth = 16401.85;
  static double cardsBalance = 9727.75;

  static final recentTransactions = [
    TransactionModel(
      id: '1',
      title: 'Coffee at Starbucks',
      category: 'Food & Dining',
      amount: 450.00,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      type: 'debit',
      icon: '☕',
    ),
    TransactionModel(
      id: '2',
      title: 'Salary Credit',
      category: 'Income',
      amount: 500000.00,
      date: DateTime.now().subtract(const Duration(days: 1)),
      type: 'credit',
      icon: '💰',
    ),
    TransactionModel(
      id: '3',
      title: 'Netflix Subscription',
      category: 'Subscriptions',
      amount: 649.00,
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: 'debit',
      icon: '🎬',
    ),
    TransactionModel(
      id: '4',
      title: 'Gym Membership',
      category: 'Fitness',
      amount: 1500.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: 'debit',
      icon: '💪',
    ),
  ];
}

// ==================== DASHBOARD SCREEN ====================

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ResponsiveUtils.init(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Animated Header
          _buildAnimatedHeader(context),

          // Main Content
          SliverList(
            delegate: SliverChildListDelegate([
              // Payment Cards Section
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 100),
                child: _buildPaymentCardsSection(context),
              ),

              ResponsiveSpacer(),

              // Quick Actions
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 200),
                child: _buildQuickActionsSection(context),
              ),

              ResponsiveSpacer(),

              // Payment Methods Section
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 300),
                child: _buildPaymentMethodsSection(context),
              ),

              ResponsiveSpacer(),

              // Promo & Discount Section
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 350),
                child: _buildPromoSection(context),
              ),

              ResponsiveSpacer(),

              // Spending Section
              ScrollAnimatedWidget(
                delay: const Duration(milliseconds: 400),
                duration: const Duration(milliseconds: 600),
                child: _buildSpendingSection(context),
              ),

              const SizedBox(height: 24),
            ]),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAnimatedHeader(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      toolbarHeight: 120,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: Colors.white,
          padding: EdgeInsets.fromLTRB(
            ResponsiveUtils.responsive(16.0, tablet: 20, desktop: 24),
            16,
            ResponsiveUtils.responsive(16.0, tablet: 20, desktop: 24),
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ResponsiveText(
                        'My Balance',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.grey600,
                        ),
                        mobileScaleFactor: 0.9,
                        tabletScaleFactor: 1.0,
                        desktopScaleFactor: 1.1,
                      ),
                      const SizedBox(height: 4),
                      ResponsiveText(
                        '\$${_MockDashboardData.netWorth.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                        mobileScaleFactor: 1.0,
                        tabletScaleFactor: 1.15,
                        desktopScaleFactor: 1.3,
                      ),
                    ],
                  ),
                  AnimatedInteractiveButton(
                    onPressed: () {},
                    scaleDown: 0.9,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.notifications_outlined,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ResponsiveText(
                'Alexander Michael',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                mobileScaleFactor: 1.0,
                tabletScaleFactor: 1.05,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentCardsSection(BuildContext context) {
    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Payment Method',
                style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
              ),
              ResponsiveText(
                '\$${_MockDashboardData.cardsBalance.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: ResponsiveUtils.responsive(
              180.0,
              tablet: 200,
              desktop: 220,
            ),
            child: PageView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) {
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.95, end: 1.0),
                  duration: const Duration(milliseconds: 300),
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: _buildPaymentCard(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCard(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.7),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WealthVault Bank',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '◯◯',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ],
          ),
          Text(
            '0000 0000 0000 0000',
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cardholder',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Name',
                    style: TextStyle(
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
                    'Expires',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '10 / 22',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsSection(BuildContext context) {
    ResponsiveUtils.init(context);

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Balance',
            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 12),
          ResponsiveGrid(
            mobileColumns: 4,
            tabletColumns: 4,
            desktopColumns: 4,
            spacing: UIConstants.spacing12,
            padding: EdgeInsets.zero,
            children: [
              _buildQuickActionButton(CupertinoIcons.paperplane, 'Send', () {}),
              _buildQuickActionButton(
                CupertinoIcons.arrow_turn_up_left,
                'Request',
                () {},
              ),
              _buildQuickActionButton(CupertinoIcons.creditcard, 'Pay', () {}),
              _buildQuickActionButton(
                CupertinoIcons.plus_circle,
                'Top-up',
                () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return AnimatedInteractiveButton(
      onPressed: onTap,
      scaleDown: 0.85,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            ),
            child: Icon(icon, color: AppTheme.primaryColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCardsSection(BuildContext context) {
    ResponsiveUtils.init(context);

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Trust Cards',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              AnimatedInteractiveButton(
                onPressed: () {},
                child: Text(
                  'View all',
                  style: TextStyle(fontSize: 12, color: AppTheme.primaryColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: ResponsiveUtils.responsive(
              150.0,
              tablet: 180,
              desktop: 200,
            ),
            child: PageView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, index) {
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.9, end: 1.0),
                  duration: const Duration(milliseconds: 400),
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(
                        UIConstants.radiusMedium,
                      ),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.creditcard,
                            size: 40,
                            color: AppTheme.primaryColor.withOpacity(0.3),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Card ${index + 1}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '****  ****  ****  0000',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.grey600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpendingSection(BuildContext context) {
    ResponsiveUtils.init(context);

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Trust Spending',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              AnimatedInteractiveButton(
                onPressed: () {},
                child: Text(
                  'View all',
                  style: TextStyle(fontSize: 12, color: AppTheme.primaryColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._MockDashboardData.recentTransactions
              .take(3)
              .toList()
              .asMap()
              .entries
              .map((entry) {
                return ScrollAnimatedWidget(
                  delay: Duration(milliseconds: entry.key * 150),
                  child: _buildTransactionItemAnimated(entry.value),
                );
              }),
        ],
      ),
    );
  }

  Widget _buildTransactionItemAnimated(TransactionModel transaction) {
    final isDebit = transaction.type == 'debit';

    return AnimatedInteractiveButton(
      onPressed: () {},
      padding: EdgeInsets.zero,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDebit
                    ? Colors.red.withOpacity(0.1)
                    : Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              ),
              child: Center(
                child: Text(
                  transaction.icon ?? '❓',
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
                    transaction.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    transaction.category,
                    style: TextStyle(fontSize: 12, color: AppTheme.grey600),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isDebit ? '-' : '+'}₹${transaction.amount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isDebit ? Colors.red : Colors.green,
                  ),
                ),
                Text(
                  _formatTime(transaction.date),
                  style: TextStyle(fontSize: 11, color: AppTheme.grey600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  Widget _buildPaymentMethodsSection(BuildContext context) {
    ResponsiveUtils.init(context);

    final paymentMethods = [
      {'icon': '🌐', 'label': 'Internet'},
      {'icon': '⚡', 'label': 'Electricity'},
      {'icon': '🎟️', 'label': 'Voucher'},
      {'icon': '🏥', 'label': 'Assurance'},
      {'icon': '📱', 'label': 'Mobile Credit'},
      {'icon': '📄', 'label': 'Bill'},
      {'icon': '🛍️', 'label': 'Merchant'},
      {'icon': '⋯', 'label': 'More'},
    ];

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment List',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          ResponsiveGrid(
            mobileColumns: 4,
            tabletColumns: 4,
            desktopColumns: 8,
            spacing: UIConstants.spacing12,
            padding: EdgeInsets.zero,
            children: paymentMethods.map((method) {
              return _buildPaymentMethodItem(method['icon']!, method['label']!);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodItem(String icon, String label) {
    return AnimatedInteractiveButton(
      onPressed: () {},
      scaleDown: 0.85,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPromoSection(BuildContext context) {
    ResponsiveUtils.init(context);

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Promo & Discount',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              AnimatedInteractiveButton(
                onPressed: () {},
                child: Text(
                  'See more',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryDark,
                  AppTheme.primaryColor.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Special Offer for',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Today's Top-Up",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Get discount for every\ntop-up today',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text('🎁', style: TextStyle(fontSize: 24)),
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
