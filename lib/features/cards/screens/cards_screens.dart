import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Card Model
class CardModel {
  final String id;
  final String cardNumber;
  final String cardHolder;
  final String cardType; // Credit/Debit
  final String bankName;
  final double creditLimit;
  final double usedAmount;
  final DateTime expiryDate;
  final bool isFrozen;
  final String? cardIcon;

  CardModel({
    required this.id,
    required this.cardNumber,
    required this.cardHolder,
    required this.cardType,
    required this.bankName,
    required this.creditLimit,
    required this.usedAmount,
    required this.expiryDate,
    required this.isFrozen,
    this.cardIcon,
  });
}

/// Card Control Model
class CardControlModel {
  final String id;
  final String title;
  final String description;
  final bool isEnabled;
  final IconData icon;
  final Color color;

  CardControlModel({
    required this.id,
    required this.title,
    required this.description,
    required this.isEnabled,
    required this.icon,
    required this.color,
  });
}

// ==================== MOCK DATA ====================

class _MockCardsData {
  static final cards = [
    CardModel(
      id: '1',
      cardNumber: '4532****1234',
      cardHolder: 'John Doe',
      cardType: 'Credit',
      bankName: 'HDFC Bank',
      creditLimit: 500000.0,
      usedAmount: 12500.0,
      expiryDate: DateTime(2026, 12, 31),
      isFrozen: false,
      cardIcon: '💳',
    ),
    CardModel(
      id: '2',
      cardNumber: '5104****5678',
      cardHolder: 'John Doe',
      cardType: 'Debit',
      bankName: 'HDFC Bank',
      creditLimit: 0.0,
      usedAmount: 0.0,
      expiryDate: DateTime(2027, 6, 30),
      isFrozen: false,
      cardIcon: '🏧',
    ),
    CardModel(
      id: '3',
      cardNumber: '6011****9876',
      cardHolder: 'John Doe',
      cardType: 'Credit',
      bankName: 'ICICI Bank',
      creditLimit: 300000.0,
      usedAmount: 45000.0,
      expiryDate: DateTime(2026, 8, 31),
      isFrozen: true,
      cardIcon: '💳',
    ),
  ];

  static final cardControls = [
    CardControlModel(
      id: 'freeze',
      title: 'Freeze Card',
      description: 'Temporarily block all transactions',
      isEnabled: false,
      icon: Icons.lock_outline,
      color: Colors.orange,
    ),
    CardControlModel(
      id: 'contactless',
      title: 'Contactless Payments',
      description: 'Enable/disable tap to pay',
      isEnabled: true,
      icon: Icons.nfc,
      color: Colors.blue,
    ),
    CardControlModel(
      id: 'online',
      title: 'Online Transactions',
      description: 'Enable/disable online purchases',
      isEnabled: true,
      icon: Icons.shopping_cart_outlined,
      color: Colors.green,
    ),
    CardControlModel(
      id: 'international',
      title: 'International',
      description: 'Enable/disable foreign transactions',
      isEnabled: true,
      icon: Icons.public_outlined,
      color: Colors.purple,
    ),
    CardControlModel(
      id: 'otp',
      title: 'OTP for All Txns',
      description: 'Require OTP verification',
      isEnabled: true,
      icon: Icons.security_outlined,
      color: Colors.red,
    ),
    CardControlModel(
      id: 'withdrawal',
      title: 'ATM Withdrawal',
      description: 'Enable/disable cash withdrawals',
      isEnabled: true,
      icon: Icons.credit_card_outlined,
      color: Colors.indigo,
    ),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Card Display Widget
class CardDisplayWidget extends StatelessWidget {
  final CardModel card;
  final VoidCallback onTap;

  const CardDisplayWidget({
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200,
        margin: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withOpacity(0.8),
              AppTheme.primaryColor.withOpacity(0.4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(UIConstants.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  card.bankName.split(' ')[0],
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(card.cardIcon ?? '💳',
                    style: const TextStyle(fontSize: 32)),
              ],
            ),
            // Middle Section
            Row(
              children: [
                Container(
                  width: 50,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.sim_card_download_outlined,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: UIConstants.spacing16),
                if (card.isFrozen)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: UIConstants.spacing8,
                      vertical: UIConstants.spacing4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      '🔒 Frozen',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            // Bottom Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.cardNumber,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'CARD HOLDER',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          card.cardHolder,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'EXPIRES',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          '${card.expiryDate.month.toString().padLeft(2, '0')}/${card.expiryDate.year.toString().substring(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Control Toggle Widget
class ControlToggleWidget extends StatefulWidget {
  final CardControlModel control;
  final ValueChanged<bool> onChanged;

  const ControlToggleWidget({
    required this.control,
    required this.onChanged,
  });

  @override
  State<ControlToggleWidget> createState() => _ControlToggleWidgetState();
}

class _ControlToggleWidgetState extends State<ControlToggleWidget> {
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.control.isEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: widget.control.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            ),
            child: Icon(
              widget.control.icon,
              color: widget.control.color,
              size: 24,
            ),
          ),
          const SizedBox(width: UIConstants.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.control.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  widget.control.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _isEnabled,
            onChanged: (value) {
              setState(() => _isEnabled = value);
              widget.onChanged(value);
            },
            activeColor: widget.control.color,
          ),
        ],
      ),
    );
  }
}

/// Spending Limit Widget
class SpendingLimitInputWidget extends StatefulWidget {
  final String category;
  final double currentLimit;
  final ValueChanged<double> onLimitChanged;

  const SpendingLimitInputWidget({
    required this.category,
    required this.currentLimit,
    required this.onLimitChanged,
  });

  @override
  State<SpendingLimitInputWidget> createState() =>
      _SpendingLimitInputWidgetState();
}

class _SpendingLimitInputWidgetState extends State<SpendingLimitInputWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        TextEditingController(text: widget.currentLimit.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.category,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          TextFormField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: '₹ ',
              hintText: '0',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                borderSide: const BorderSide(color: AppTheme.grey200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                borderSide: const BorderSide(color: AppTheme.grey200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                borderSide: const BorderSide(
                  color: AppTheme.primaryColor,
                  width: 2,
                ),
              ),
            ),
            onChanged: (value) {
              final limit = double.tryParse(value) ?? 0.0;
              widget.onLimitChanged(limit);
            },
          ),
        ],
      ),
    );
  }
}

// ==================== CARDS LIST SCREEN ====================

class CardsListScreen extends ConsumerWidget {
  const CardsListScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = _MockCardsData.cards;
    final creditCards = cards.where((c) => c.cardType == 'Credit').toList();
    final debitCards = cards.where((c) => c.cardType == 'Debit').toList();

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('My Cards'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Stats
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Total Cards', '${cards.length}', '🏷️'),
                  _buildStatItem('Active',
                      '${cards.where((c) => !c.isFrozen).length}', '✅'),
                  _buildStatItem('Blocked',
                      '${cards.where((c) => c.isFrozen).length}', '🚫'),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Credit Cards Section
            if (creditCards.isNotEmpty) ...[
              Text(
                'Credit Cards',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ) ??
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: UIConstants.spacing12),
              ...creditCards.map((card) => CardDisplayWidget(
                    card: card,
                    onTap: () =>
                        context.push('/card-details/${card.id}', extra: card),
                  )),
              const SizedBox(height: UIConstants.spacing24),
            ],

            // Debit Cards Section
            if (debitCards.isNotEmpty) ...[
              Text(
                'Debit Cards',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ) ??
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: UIConstants.spacing12),
              ...debitCards.map((card) => CardDisplayWidget(
                    card: card,
                    onTap: () =>
                        context.push('/card-details/${card.id}', extra: card),
                  )),
            ],

            const SizedBox(height: UIConstants.spacing24),

            // Apply new Card Button
            SizedBox(
              width: double.infinity,
              height: UIConstants.buttonHeightLarge,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Card application coming soon!')),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Apply for New Card'),
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, String icon) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: UIConstants.spacing4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: UIConstants.spacing4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
        ),
      ],
    );
  }
}

// ==================== CARD DETAILS SCREEN ====================

class CardDetailsScreen extends ConsumerWidget {
  final String cardId;
  final CardModel? card;

  const CardDetailsScreen({
    required this.cardId,
    this.card,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayCard =
        card ?? _MockCardsData.cards.firstWhere((c) => c.id == cardId);
    final controls = _MockCardsData.cardControls;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.grey50,
        appBar: AppBar(
          title: const Text('Card Details'),
          elevation: 0,
          backgroundColor: AppTheme.grey50,
          foregroundColor: Colors.black,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Controls'),
              Tab(text: 'Limits'),
            ],
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.grey600,
            indicatorColor: AppTheme.primaryColor,
          ),
        ),
        body: TabBarView(
          children: [
            _buildOverviewTab(context, displayCard),
            _buildControlsTab(context, controls),
            _buildLimitsTab(context, displayCard),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab(BuildContext context, CardModel card) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardDisplayWidget(card: card, onTap: () {}),
          const SizedBox(height: UIConstants.spacing24),
          _buildInfoSection(
            title: 'Card Information',
            children: [
              _buildInfoRow('Card Number', card.cardNumber),
              _buildInfoRow('Card Type', card.cardType),
              _buildInfoRow('Bank', card.bankName),
              _buildInfoRow('Card Holder', card.cardHolder),
              _buildInfoRow('Expiry Date',
                  '${card.expiryDate.month.toString().padLeft(2, '0')}/${card.expiryDate.year.toString().substring(2)}'),
              _buildInfoRow('Status', card.isFrozen ? '🔒 Frozen' : '✅ Active'),
            ],
          ),
          const SizedBox(height: UIConstants.spacing16),
          if (card.cardType == 'Credit') ...[
            _buildInfoSection(
              title: 'Credit Usage',
              children: [
                _buildProgressRow(
                  context,
                  'Used Amount',
                  '₹${card.usedAmount.toStringAsFixed(0)}',
                  'of ₹${card.creditLimit.toStringAsFixed(0)}',
                  card.usedAmount / card.creditLimit,
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing16),
          ],
          _buildInfoSection(
            title: 'Quick Actions',
            children: [
              _buildActionButton('Pin Change', Icons.lock, Colors.blue),
              _buildActionButton(
                  'Card Lock', Icons.lock_outline, Colors.orange),
              _buildActionButton('Block Card', Icons.cancel, Colors.red),
              _buildActionButton(
                  'Replace Card', Icons.credit_card, Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlsTab(
      BuildContext context, List<CardControlModel> controls) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manage card security and transaction settings',
            style: TextStyle(color: AppTheme.grey600, fontSize: 12),
          ),
          const SizedBox(height: UIConstants.spacing16),
          ...controls.map((control) => ControlToggleWidget(
                control: control,
                onChanged: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${control.title} ${value ? 'enabled' : 'disabled'}'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              )),
        ],
      ),
    );
  }

  Widget _buildLimitsTab(BuildContext context, CardModel card) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Set spending limits for different transaction types',
            style: TextStyle(color: AppTheme.grey600, fontSize: 12),
          ),
          const SizedBox(height: UIConstants.spacing16),
          SpendingLimitInputWidget(
            category: 'Daily Limit',
            currentLimit: 100000,
            onLimitChanged: (value) {},
          ),
          SpendingLimitInputWidget(
            category: 'Monthly Limit',
            currentLimit: 500000,
            onLimitChanged: (value) {},
          ),
          SpendingLimitInputWidget(
            category: 'International Limit',
            currentLimit: 250000,
            onLimitChanged: (value) {},
          ),
          SpendingLimitInputWidget(
            category: 'ATM Withdrawal Limit',
            currentLimit: 50000,
            onLimitChanged: (value) {},
          ),
          const SizedBox(height: UIConstants.spacing16),
          SizedBox(
            width: double.infinity,
            height: UIConstants.buttonHeightLarge,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Limits updated successfully!')),
                );
              },
              child: const Text('Update Limits'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: UIConstants.spacing16),
            child: Column(children: children),
          ),
          const SizedBox(height: UIConstants.spacing16),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
          Text(value,
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildProgressRow(
    BuildContext context,
    String label,
    String current,
    String max,
    double progress,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
            Text('$current $max', style: const TextStyle(fontSize: 12)),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AppTheme.grey200,
            valueColor: AlwaysStoppedAnimation<Color>(
              progress > 0.8 ? Colors.red : AppTheme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UIConstants.spacing8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: UIConstants.spacing12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: UIConstants.spacing12),
                Text(label, style: const TextStyle(fontSize: 13)),
                const Spacer(),
                Icon(Icons.arrow_forward_ios,
                    size: 14, color: AppTheme.grey400),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
