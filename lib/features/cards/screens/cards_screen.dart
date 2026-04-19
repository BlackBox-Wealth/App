import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:secure_wealth_guardian/app/theme/premium_components.dart';
import 'package:secure_wealth_guardian/app/theme/premium_theme.dart';
import 'package:secure_wealth_guardian/core/constants/enhanced_design_system.dart';
import 'package:secure_wealth_guardian/core/utils/animation_utils.dart';
import 'package:secure_wealth_guardian/core/utils/responsive_layout.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';
import 'package:secure_wealth_guardian/shared/widgets/modern_widgets.dart';

/// Model for card data
class CardData {
  final String cardNumber;
  final String cardholderName;
  final String expiryDate;
  final String cvv;
  final bool isDebit;
  final String bankName;

  CardData({
    required this.cardNumber,
    required this.cardholderName,
    required this.expiryDate,
    required this.cvv,
    required this.isDebit,
    required this.bankName,
  });
}

/// Model for transaction data
class TransactionData {
  final String name;
  final String date;
  final double amount;
  final IconData icon;
  final Color iconColor;
  final String category;

  TransactionData({
    required this.name,
    required this.date,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.category,
  });
}

class CardsScreen extends StatefulWidget {
  const CardsScreen({Key? key}) : super(key: key);

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  late PageController _pageController;
  int _currentCardIndex = 0;

  // Sample card data
  final List<CardData> cards = [
    CardData(
      cardNumber: '0000 0000 0000 0000',
      cardholderName: 'Lorem Ipsum',
      expiryDate: '10 / 22',
      cvv: '123',
      isDebit: true,
      bankName: 'Securewealth Bank',
    ),
    CardData(
      cardNumber: '1111 1111 1111 1111',
      cardholderName: 'Lorem Ipsum',
      expiryDate: '12 / 24',
      cvv: '456',
      isDebit: false,
      bankName: 'Securewealth Credit',
    ),
    CardData(
      cardNumber: '2222 2222 2222 2222',
      cardholderName: 'Lorem Ipsum',
      expiryDate: '08 / 25',
      cvv: '789',
      isDebit: true,
      bankName: 'Securewealth Savings',
    ),
  ];

  // Sample transaction data
  final List<TransactionData> transactions = [
    TransactionData(
      name: 'Lorem Ipsum',
      date: 'Mar 20, 2024',
      amount: -150.00,
      icon: Icons.shopping_bag,
      iconColor: Colors.orange,
      category: 'Shopping',
    ),
    TransactionData(
      name: 'Lorem Ipsum',
      date: 'Mar 19, 2024',
      amount: -75.50,
      icon: Icons.local_restaurant,
      iconColor: Colors.red,
      category: 'Food',
    ),
    TransactionData(
      name: 'Salary Deposit',
      date: 'Mar 15, 2024',
      amount: 5000.00,
      icon: Icons.trending_up,
      iconColor: Colors.green,
      category: 'Income',
    ),
    TransactionData(
      name: 'Electricity Bill',
      date: 'Mar 14, 2024',
      amount: -120.00,
      icon: Icons.flash_on,
      iconColor: Colors.yellow,
      category: 'Bills',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    return Scaffold(
      appBar: ModernAppBar(
        title: 'My Cards',
        actions: [
          AnimatedInteractiveButton(
            onPressed: () => _showAddCardDialog(),
            child: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // ==================== CARD CAROUSEL ====================
            SizedBox(
              height:
                  ResponsiveUtils.responsive(220.0, tablet: 240, desktop: 260),
              child: PageView.builder(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) {
                  setState(() => _currentCardIndex = index);
                },
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  return ScrollAnimatedWidget(
                    child: _buildCardCarousel(cards[index], index),
                  );
                },
              ),
            ),

            // ==================== CARD INDICATORS ====================
            Padding(
              padding: EdgeInsets.all(EnhancedDesignSystem.spacing16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  cards.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(
                      horizontal: EnhancedDesignSystem.spacing4,
                    ),
                    width: _currentCardIndex == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: _currentCardIndex == index
                          ? EnhancedDesignSystem.primaryColor
                          : EnhancedDesignSystem.grey300,
                    ),
                  ),
                ),
              ),
            ),

            // ==================== QUICK ACTIONS ====================
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: EnhancedDesignSystem.spacing16,
              ),
              child: ResponsiveMultiColumn(
                mobileChildrenPerRow: 3,
                tabletChildrenPerRow: 3,
                desktopChildrenPerRow: 3,
                spacing: EnhancedDesignSystem.spacing12,
                padding: EdgeInsets.zero,
                children: [
                  AnimatedInteractiveButton(
                    onPressed: () => _handleTransfer(),
                    child: ModernButton(
                      label: 'Transfer',
                      icon: Icons.send,
                      onPressed: () {},
                      style: ButtonStyle.primary,
                      height: EnhancedDesignSystem.buttonHeightMD,
                    ),
                  ),
                  AnimatedInteractiveButton(
                    onPressed: () => _handleRequest(),
                    child: ModernButton(
                      label: 'Request',
                      icon: Icons.call_received,
                      onPressed: () {},
                      style: ButtonStyle.secondary,
                      height: EnhancedDesignSystem.buttonHeightMD,
                    ),
                  ),
                  AnimatedInteractiveButton(
                    onPressed: () => _handleLockCard(),
                    child: ModernButton(
                      label: 'Lock Card',
                      icon: Icons.lock,
                      onPressed: () {},
                      style: ButtonStyle.tertiary,
                      height: EnhancedDesignSystem.buttonHeightMD,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: EnhancedDesignSystem.spacing24),

            // ==================== TRANSACTIONS SECTION ====================
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: EnhancedDesignSystem.spacing16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Transactions',
                    style: EnhancedDesignSystem.headlineSmall.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AnimatedInteractiveButton(
                    onPressed: () => _viewAllTransactions(),
                    child: Text(
                      'View All',
                      style: EnhancedDesignSystem.labelMedium.copyWith(
                        color: EnhancedDesignSystem.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: EnhancedDesignSystem.spacing12),

            // ==================== TRANSACTION LIST ====================
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: EnhancedDesignSystem.spacing16,
              ),
              child: Column(
                children: List.generate(
                  transactions.length,
                  (index) => Padding(
                    padding: EdgeInsets.only(
                      bottom: EnhancedDesignSystem.spacing12,
                    ),
                    child: ScrollAnimatedWidget(
                      delay: Duration(milliseconds: index * 100),
                      duration: const Duration(milliseconds: 500),
                      child: _buildTransactionItem(transactions[index]),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: EnhancedDesignSystem.spacing24),
          ],
        ),
      ),
    );
  }

  /// Build card carousel item
  Widget _buildCardCarousel(CardData card, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: EnhancedDesignSystem.spacing8,
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.95, end: 1.0),
        duration: const Duration(milliseconds: 300),
        builder: (context, scale, child) {
          return Transform.scale(scale: scale, child: child);
        },
        child: GestureDetector(
          onTap: () => _showCardDetails(card),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                EnhancedDesignSystem.radiusLG,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Background gradient
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      EnhancedDesignSystem.radiusLG,
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        EnhancedDesignSystem.primaryColor,
                        EnhancedDesignSystem.primaryColor.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),

                // Card content
                Padding(
                  padding: EdgeInsets.all(
                    EnhancedDesignSystem.spacing20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top section - Bank name and chip
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            card.bankName,
                            style: EnhancedDesignSystem.titleMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(
                              EnhancedDesignSystem.spacing4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              '◯◯',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Middle section - Card number
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          card.cardNumber,
                          style: EnhancedDesignSystem.headlineSmall.copyWith(
                            color: Colors.white,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      // Bottom section - Cardholder and expiry
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cardholder',
                                style: EnhancedDesignSystem.labelSmall.copyWith(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                              SizedBox(
                                height: EnhancedDesignSystem.spacing4,
                              ),
                              Text(
                                card.cardholderName,
                                style: EnhancedDesignSystem.bodyMedium.copyWith(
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
                                style: EnhancedDesignSystem.labelSmall.copyWith(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                              SizedBox(
                                height: EnhancedDesignSystem.spacing4,
                              ),
                              Text(
                                card.expiryDate,
                                style: EnhancedDesignSystem.bodyMedium.copyWith(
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build transaction item
  Widget _buildTransactionItem(TransactionData transaction) {
    final isIncome = transaction.amount > 0;
    return AnimatedInteractiveButton(
      onPressed: () => _showTransactionDetails(transaction),
      child: PremiumCard(
        borderRadius: EnhancedDesignSystem.radiusMD,
        padding: EdgeInsets.symmetric(
          horizontal: EnhancedDesignSystem.spacing12,
          vertical: EnhancedDesignSystem.spacing12,
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              decoration: BoxDecoration(
                color: transaction.iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(
                  EnhancedDesignSystem.radiusMD,
                ),
              ),
              padding: EdgeInsets.all(
                EnhancedDesignSystem.spacing8,
              ),
              child: Icon(
                transaction.icon,
                color: transaction.iconColor,
                size: EnhancedDesignSystem.iconMD,
              ),
            ),

            SizedBox(width: EnhancedDesignSystem.spacing12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.name,
                    style: EnhancedDesignSystem.titleMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: EnhancedDesignSystem.spacing4),
                  Text(
                    '${transaction.category} • ${transaction.date}',
                    style: EnhancedDesignSystem.bodySmall.copyWith(
                      color: EnhancedDesignSystem.grey500,
                    ),
                  ),
                ],
              ),
            ),

            // Amount
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isIncome ? '+' : '-'}\$${transaction.amount.abs().toStringAsFixed(2)}',
                  style: EnhancedDesignSystem.titleMedium.copyWith(
                    color: isIncome ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== ACTION HANDLERS ====================

  void _showAddCardDialog() {
    DialogHelper.showSnackbar(
      context,
      '+ Add new card',
    );
  }

  void _handleTransfer() {
    DialogHelper.showSnackbar(
      context,
      'Transfer initiated',
    );
  }

  void _handleRequest() {
    DialogHelper.showSnackbar(
      context,
      'Request money',
    );
  }

  void _handleLockCard() {
    DialogHelper.showSnackbar(
      context,
      'Card locked successfully',
    );
  }

  void _viewAllTransactions() {
    DialogHelper.showSnackbar(
      context,
      'View all transactions',
    );
  }

  void _showCardDetails(CardData card) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _CardDetailsBottomSheet(card: card),
    );
  }

  void _showTransactionDetails(TransactionData transaction) {
    DialogHelper.showAlert(
      context,
      title: transaction.name,
      message:
          'Amount: \$${transaction.amount.abs()}\nDate: ${transaction.date}\nCategory: ${transaction.category}',
    );
  }
}

/// Bottom sheet for card details
class _CardDetailsBottomSheet extends StatelessWidget {
  final CardData card;

  const _CardDetailsBottomSheet({
    Key? key,
    required this.card,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(EnhancedDesignSystem.radiusLG),
          topRight: Radius.circular(EnhancedDesignSystem.radiusLG),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(EnhancedDesignSystem.spacing24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Card Details',
                  style: EnhancedDesignSystem.headlineLarge.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close),
                ),
              ],
            ),

            SizedBox(height: EnhancedDesignSystem.spacing20),

            // Card details grid
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: EnhancedDesignSystem.spacing16,
              crossAxisSpacing: EnhancedDesignSystem.spacing16,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildDetailCard('Card Number', card.cardNumber),
                _buildDetailCard('Cardholder', card.cardholderName),
                _buildDetailCard('Expiry Date', card.expiryDate),
                _buildDetailCard('CVV', card.cvv),
              ],
            ),

            SizedBox(height: EnhancedDesignSystem.spacing24),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ModernButton(
                    label: 'Lock Card',
                    onPressed: () {
                      Navigator.pop(context);
                      DialogHelper.showSnackbar(context, 'Card locked');
                    },
                    style: ButtonStyle.secondary,
                  ),
                ),
                SizedBox(width: EnhancedDesignSystem.spacing12),
                Expanded(
                  child: ModernButton(
                    label: 'Delete Card',
                    onPressed: () {
                      Navigator.pop(context);
                      DialogHelper.showSnackbar(context, 'Card deleted');
                    },
                    style: ButtonStyle.danger,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(String label, String value) {
    return PremiumCard(
      backgroundColor: EnhancedDesignSystem.grey50,
      padding: EdgeInsets.all(EnhancedDesignSystem.spacing12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: EnhancedDesignSystem.labelSmall.copyWith(
              color: EnhancedDesignSystem.grey600,
            ),
          ),
          SizedBox(height: EnhancedDesignSystem.spacing8),
          Text(
            value,
            style: EnhancedDesignSystem.titleMedium.copyWith(
              fontWeight: FontWeight.w600,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
