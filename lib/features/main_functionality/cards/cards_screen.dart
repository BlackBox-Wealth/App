import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/utils/animation_utils.dart';

// ─── Models ───────────────────────────────────────────────────────────────────

class CardData {
  final String cardNumber;
  final String cardholderName;
  final String expiryDate;
  final String cvv;
  final bool isDebit;
  final String bankName;
  final List<Color> gradientColors;
  final double balance;

  const CardData({
    required this.cardNumber,
    required this.cardholderName,
    required this.expiryDate,
    required this.cvv,
    required this.isDebit,
    required this.bankName,
    required this.gradientColors,
    required this.balance,
  });
}

class _TxnData {
  final String name;
  final String date;
  final double amount;
  final IconData icon;
  final Color color;
  final String category;

  const _TxnData({
    required this.name,
    required this.date,
    required this.amount,
    required this.icon,
    required this.color,
    required this.category,
  });
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class CardsScreen extends StatefulWidget {
  const CardsScreen({Key? key}) : super(key: key);

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  late PageController _pageController;
  int _currentIndex = 0;

  static const _cards = [
    CardData(
      cardNumber: '4532 1234 5678 8934',
      cardholderName: 'Sajibur Rahman',
      expiryDate: '09/28',
      cvv: '412',
      isDebit: true,
      bankName: 'WealthVault Bank',
      gradientColors: [Color(0xFF0052A3), Color(0xFF1A7FE0)],
      balance: 86290.49,
    ),
    CardData(
      cardNumber: '5412 7534 1290 2241',
      cardholderName: 'Sajibur Rahman',
      expiryDate: '03/27',
      cvv: '891',
      isDebit: false,
      bankName: 'WealthVault Credit',
      gradientColors: [Color(0xFF1F2937), Color(0xFF374151)],
      balance: 150000.00,
    ),
    CardData(
      cardNumber: '3714 4963 5398 431',
      cardholderName: 'Sajibur Rahman',
      expiryDate: '11/26',
      cvv: '234',
      isDebit: true,
      bankName: 'WealthVault Savings',
      gradientColors: [Color(0xFF065F46), Color(0xFF059669)],
      balance: 42500.00,
    ),
  ];

  static const _transactions = [
    _TxnData(
      name: 'Amazon',
      date: 'Today, 2:30 PM',
      amount: -2499,
      icon: CupertinoIcons.cart_fill,
      color: Color(0xFFF97316),
      category: 'Shopping',
    ),
    _TxnData(
      name: 'Salary Credit',
      date: 'Yesterday',
      amount: 85000,
      icon: CupertinoIcons.briefcase_fill,
      color: Color(0xFF10B981),
      category: 'Income',
    ),
    _TxnData(
      name: 'Swiggy',
      date: 'Jun 24',
      amount: -342,
      icon: CupertinoIcons.flame_fill,
      color: Color(0xFFEF4444),
      category: 'Food',
    ),
    _TxnData(
      name: 'Netflix',
      date: 'Jun 22',
      amount: -649,
      icon: CupertinoIcons.play_rectangle_fill,
      color: Color(0xFF6366F1),
      category: 'Entertainment',
    ),
    _TxnData(
      name: 'Electricity Bill',
      date: 'Jun 20',
      amount: -1200,
      icon: CupertinoIcons.bolt_fill,
      color: Color(0xFFF59E0B),
      category: 'Bills',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Cards'),
        elevation: 0,
        backgroundColor: const Color(0xFFF8F9FB),
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Card Carousel ──
            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (i) => setState(() => _currentIndex = i),
                itemCount: _cards.length,
                itemBuilder: (_, i) => _CardTile(
                  card: _cards[i],
                  onTap: () => _showCardDetails(_cards[i]),
                ),
              ),
            ),

            // ── Dot Indicators ──
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_cards.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _currentIndex == i ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: _currentIndex == i
                          ? AppTheme.primaryColor
                          : AppTheme.grey300,
                    ),
                  );
                }),
              ),
            ),

            // ── Balance Summary ──
            _BalanceSummary(card: _cards[_currentIndex]),

            const SizedBox(height: 20),

            // ── Quick Actions ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _QuickAction(
                    icon: CupertinoIcons.arrow_up_right,
                    label: 'Transfer',
                    onTap: () => _snack('Transfer initiated'),
                  ),
                  _QuickAction(
                    icon: CupertinoIcons.arrow_down_left,
                    label: 'Request',
                    onTap: () => _snack('Request money'),
                  ),
                  _QuickAction(
                    icon: CupertinoIcons.lock_fill,
                    label: 'Lock Card',
                    onTap: () => _snack('Card locked'),
                    isDestructive: true,
                  ),
                  _QuickAction(
                    icon: CupertinoIcons.settings,
                    label: 'Settings',
                    onTap: () => _snack('Card settings'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Card Limits ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _CardLimitsCard(card: _cards[_currentIndex]),
            ),

            const SizedBox(height: 24),

            // ── Transactions ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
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
                      'View All',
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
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
                  children: List.generate(_transactions.length, (i) {
                    final t = _transactions[i];
                    return Column(
                      children: [
                        _TxnTile(txn: t, onTap: () => _showTxnDetails(t)),
                        if (i < _transactions.length - 1)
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
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  void _showCardDetails(CardData card) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CardDetailsSheet(card: card),
    );
  }

  void _showTxnDetails(_TxnData t) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(t.name),
        content: Text(
          'Amount: ₹${t.amount.abs().toStringAsFixed(2)}\nDate: ${t.date}\nCategory: ${t.category}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

// ─── Card Tile (Frosted Glass) ────────────────────────────────────────────────

class _CardTile extends StatelessWidget {
  final CardData card;
  final VoidCallback onTap;
  const _CardTile({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.94, end: 1.0),
          duration: const Duration(milliseconds: 350),
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: card.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: card.gradientColors.first.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Decorative circles
                Positioned(
                  top: -30,
                  right: -20,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  left: 20,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                ),
                // Card content
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            card.bankName,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.85),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // Chip
                          Container(
                            width: 32,
                            height: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFCD34D).withOpacity(0.85),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        card.cardNumber,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          letterSpacing: 2.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CardLabel(
                            label: 'CARDHOLDER',
                            value: card.cardholderName,
                          ),
                          _CardLabel(
                            label: 'EXPIRES',
                            value: card.expiryDate,
                            align: CrossAxisAlignment.end,
                          ),
                          Text(
                            card.isDebit ? 'VISA' : 'MC',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardLabel extends StatelessWidget {
  final String label;
  final String value;
  final CrossAxisAlignment align;
  const _CardLabel({
    required this.label,
    required this.value,
    this.align = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 8,
            color: Colors.white.withOpacity(0.6),
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ─── Balance Summary ──────────────────────────────────────────────────────────

class _BalanceSummary extends StatelessWidget {
  final CardData card;
  const _BalanceSummary({required this.card});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(18),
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
        child: Row(
          children: [
            Expanded(
              child: _SummaryItem(
                label: card.isDebit ? 'Available Balance' : 'Credit Limit',
                value: '₹${card.balance.toStringAsFixed(0)}',
                color: AppTheme.primaryColor,
              ),
            ),
            Container(width: 1, height: 40, color: AppTheme.grey100),
            Expanded(
              child: _SummaryItem(
                label: 'This Month',
                value: '₹4,690',
                color: AppTheme.dangerColor,
              ),
            ),
            Container(width: 1, height: 40, color: AppTheme.grey100),
            Expanded(
              child: _SummaryItem(
                label: 'Rewards',
                value: '2,340 pts',
                color: const Color(0xFFF59E0B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// ─── Quick Action ─────────────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppTheme.dangerColor : AppTheme.primaryColor;
    return Expanded(
      child: AnimatedInteractiveButton(
        onPressed: onTap,
        scaleDown: 0.88,
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Card Limits Card ─────────────────────────────────────────────────────────

class _CardLimitsCard extends StatelessWidget {
  final CardData card;
  const _CardLimitsCard({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
                'Spending Limit',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Monthly',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '₹38,450 spent',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey800,
                ),
              ),
              const Text(
                'of ₹1,00,000',
                style: TextStyle(fontSize: 12, color: AppTheme.grey500),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.38,
              minHeight: 8,
              backgroundColor: AppTheme.grey100,
              valueColor: AlwaysStoppedAnimation<Color>(
                card.gradientColors.first,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '₹61,550 remaining this month',
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.successColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Transaction Tile ─────────────────────────────────────────────────────────

class _TxnTile extends StatelessWidget {
  final _TxnData txn;
  final VoidCallback onTap;
  const _TxnTile({required this.txn, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isIncome = txn.amount > 0;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: txn.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(txn.icon, color: txn.color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    txn.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${txn.category}  ·  ${txn.date}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.grey500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '${isIncome ? '+' : '-'}₹${txn.amount.abs().toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isIncome ? AppTheme.successColor : AppTheme.grey900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Card Details Bottom Sheet (Frosted Glass) ────────────────────────────────

class _CardDetailsSheet extends StatelessWidget {
  final CardData card;
  const _CardDetailsSheet({required this.card});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.grey300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Card Details',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppTheme.grey100,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.xmark,
                      size: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Detail grid
            Row(
              children: [
                Expanded(
                  child: _DetailTile(
                    label: 'Card Number',
                    value: card.cardNumber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _DetailTile(
                    label: 'Cardholder',
                    value: card.cardholderName,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _DetailTile(
                    label: 'Expiry Date',
                    value: card.expiryDate,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _DetailTile(label: 'CVV', value: '•••'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _SheetButton(
                    label: 'Lock Card',
                    icon: CupertinoIcons.lock_fill,
                    color: AppTheme.grey700,
                    bgColor: AppTheme.grey100,
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Card locked')),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SheetButton(
                    label: 'Report Lost',
                    icon: CupertinoIcons.exclamationmark_triangle_fill,
                    color: AppTheme.dangerColor,
                    bgColor: AppTheme.dangerColor.withOpacity(0.08),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Card reported')),
                      );
                    },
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

class _DetailTile extends StatelessWidget {
  final String label;
  final String value;
  const _DetailTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppTheme.grey500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SheetButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;
  const _SheetButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
