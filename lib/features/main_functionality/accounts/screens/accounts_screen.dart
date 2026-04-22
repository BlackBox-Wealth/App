import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/widgets/common_widgets.dart';

class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen();

  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsProvider);
    final netWorthAsync = ref.watch(netWorthProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: accountsAsync.when(
        loading: () => const LoadingWidget(message: 'Loading accounts...'),
        error: (err, stack) => ErrorMessageWidget(
          message: 'Failed to load accounts',
          onRetry: () => ref.refresh(accountsProvider),
        ),
        data: (accounts) =>
            _buildBody(context, ref, accounts, netWorthAsync),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, List<dynamic> accounts,
      AsyncValue<dynamic> netWorthAsync) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(accountsProvider);
        ref.refresh(netWorthProvider);
      },
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Net Worth Hero
          SliverToBoxAdapter(
            child: netWorthAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (netWorth) => _NetWorthHero(
                netWorth: netWorth,
                accountCount: accounts.length,
              ),
            ),
          ),

          // Filter chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: ['All', 'Savings', 'Current', 'Deposits']
                      .map((f) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _FilterChip(
                              label: f,
                              isSelected: _selectedFilter == f,
                              onTap: () =>
                                  setState(() => _selectedFilter = f),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Add account button
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _AddAccountTile(
                  onTap: () => _showAddAccountDialog(context)),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          // Accounts list
          if (accounts.isEmpty)
            SliverFillRemaining(
              child: EmptyStateWidget(
                title: 'No Accounts',
                subtitle: 'Link a bank account to get started',
                icon: Icons.account_balance_outlined,
                action: ElevatedButton(
                  onPressed: () => _showAddAccountDialog(context),
                  child: const Text('Link Account'),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _AccountCard(
                      account: accounts[index],
                      index: index,
                      onTransfer: () => _navigateToTransfer(context, accounts[index]),
                      onStatement: () => _downloadStatement(context, accounts[index]),
                      onTap: () => _navigateToDetails(context, accounts[index]),
                    ),
                  ),
                  childCount: accounts.length,
                ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  void _navigateToDetails(BuildContext context, dynamic account) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => AccountDetailsScreen(account: account)),
    );
  }

  void _navigateToTransfer(BuildContext context, dynamic account) {}

  void _downloadStatement(BuildContext context, dynamic account) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Statement download initiated'),
        action: SnackBarAction(label: 'DISMISS', onPressed: () {}),
      ),
    );
  }

  void _showAddAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Link New Account'),
        content: const Text(
            'You can link accounts from any bank using UPI or account details.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCEL')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account linking coming soon')),
              );
            },
            child: const Text('CONTINUE'),
          ),
        ],
      ),
    );
  }
}

// ─── Net Worth Hero ───────────────────────────────────────────────────────────

class _NetWorthHero extends StatelessWidget {
  final dynamic netWorth;
  final int accountCount;

  const _NetWorthHero({required this.netWorth, required this.accountCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total Balance',
              style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.75),
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Text(
            '₹${(netWorth?.netWorth ?? 0).toStringAsFixed(0)}',
            style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.5),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _HeroStat(label: 'Accounts', value: '$accountCount'),
              Container(
                  width: 1,
                  height: 28,
                  color: Colors.white.withOpacity(0.25),
                  margin: const EdgeInsets.symmetric(horizontal: 16)),
              _HeroStat(label: 'This Month', value: '+₹12,400'),
              Container(
                  width: 1,
                  height: 28,
                  color: Colors.white.withOpacity(0.25),
                  margin: const EdgeInsets.symmetric(horizontal: 16)),
              _HeroStat(label: 'Savings Rate', value: '32%'),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label;
  final String value;
  const _HeroStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 10,
                color: Colors.white.withOpacity(0.65),
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w700)),
      ],
    );
  }
}

// ─── Filter Chip ──────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip(
      {required this.label,
      required this.isSelected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.grey200,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppTheme.grey600,
          ),
        ),
      ),
    );
  }
}

// ─── Add Account Tile ─────────────────────────────────────────────────────────

class _AddAccountTile extends StatelessWidget {
  final VoidCallback onTap;
  const _AddAccountTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: AppTheme.primaryColor.withOpacity(0.2),
              style: BorderStyle.solid),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(CupertinoIcons.add,
                  color: AppTheme.primaryColor, size: 20),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Link New Account',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryColor)),
                  Text('Connect via UPI or account details',
                      style: TextStyle(fontSize: 11, color: AppTheme.grey500)),
                ],
              ),
            ),
            const Icon(CupertinoIcons.chevron_right,
                size: 16, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }
}

// ─── Account Card ─────────────────────────────────────────────────────────────

class _AccountCard extends StatelessWidget {
  final dynamic account;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onTransfer;
  final VoidCallback onStatement;

  const _AccountCard({
    required this.account,
    required this.index,
    required this.onTap,
    required this.onTransfer,
    required this.onStatement,
  });

  static const _gradients = [
    [Color(0xFF0052A3), Color(0xFF1A7FE0)],
    [Color(0xFF1F2937), Color(0xFF374151)],
    [Color(0xFF065F46), Color(0xFF059669)],
  ];

  @override
  Widget build(BuildContext context) {
    final gradient = _gradients[index % _gradients.length];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Card header with gradient
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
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
                    child: const Icon(CupertinoIcons.building_2_fill,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          account.bankName ?? 'Bank Account',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          account.accountType ?? 'Savings',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.75),
                              fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      (account.status ?? 'active')
                          .toString()
                          .toUpperCase()
                          .replaceAll('_', ' '),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5),
                    ),
                  ),
                ],
              ),
            ),

            // Balance section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Available Balance',
                              style: TextStyle(
                                  fontSize: 11, color: AppTheme.grey500)),
                          const SizedBox(height: 4),
                          Text(
                            '₹${(account.availableBalance ?? 0).toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.grey900),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Account No.',
                              style: TextStyle(
                                  fontSize: 11, color: AppTheme.grey500)),
                          const SizedBox(height: 4),
                          Text(
                            '••••${(account.accountNumber ?? '0000').toString().substring(((account.accountNumber ?? '0000').toString().length - 4).clamp(0, 100))}',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.grey700),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _ActionButton(
                          icon: CupertinoIcons.arrow_up_right,
                          label: 'Transfer',
                          onTap: onTransfer,
                          isPrimary: true,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _ActionButton(
                          icon: CupertinoIcons.doc_text,
                          label: 'Statement',
                          onTap: onStatement,
                          isPrimary: false,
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
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isPrimary ? AppTheme.primaryColor : AppTheme.grey100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 15,
                color: isPrimary ? Colors.white : AppTheme.grey700),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isPrimary ? Colors.white : AppTheme.grey700)),
          ],
        ),
      ),
    );
  }
}

// ─── Account Details Screen ───────────────────────────────────────────────────

class AccountDetailsScreen extends ConsumerWidget {
  final dynamic account;
  const AccountDetailsScreen({required this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(transactionsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: Text(account.bankName ?? 'Account Details'),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.refresh(transactionsProvider),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _buildSummaryCard(context),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildOptionsGrid(context),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: const Text('Recent Transactions',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900)),
              ),
            ),
            transactionsAsync.when(
              loading: () => const SliverToBoxAdapter(
                  child: SizedBox(height: 200, child: LoadingWidget())),
              error: (_, __) => const SliverToBoxAdapter(
                  child: SizedBox(
                      height: 200,
                      child: ErrorMessageWidget(
                          message: 'Failed to load transactions'))),
              data: (txns) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: txns.isEmpty
                    ? SliverFillRemaining(
                        child: EmptyStateWidget(
                          title: 'No Transactions',
                          subtitle: 'Your transactions will appear here',
                          icon: Icons.receipt_long_outlined,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _buildTxnItem(context, txns[index]),
                          ),
                          childCount: txns.length,
                        ),
                      ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Account Number',
              style: TextStyle(
                  fontSize: 12, color: Colors.white.withOpacity(0.7))),
          const SizedBox(height: 4),
          Text(
            '••••${(account.accountNumber ?? '0000').toString().substring(((account.accountNumber ?? '0000').toString().length - 4).clamp(0, 100))}',
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 3),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Available Balance',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.7))),
                  const SizedBox(height: 4),
                  Text(
                    '₹${(account.availableBalance ?? 0).toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Account Type',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.7))),
                  const SizedBox(height: 4),
                  Text(
                    account.accountType ?? 'Savings',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsGrid(BuildContext context) {
    final options = [
      {'icon': CupertinoIcons.arrow_up_right, 'label': 'Send Money'},
      {'icon': CupertinoIcons.arrow_down_left, 'label': 'Request'},
      {'icon': CupertinoIcons.doc_text, 'label': 'Statement'},
      {'icon': CupertinoIcons.ellipsis_circle, 'label': 'More'},
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: options.map((o) {
        return GestureDetector(
          onTap: () {},
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(o['icon'] as IconData,
                    color: AppTheme.primaryColor, size: 22),
              ),
              const SizedBox(height: 6),
              Text(o['label'] as String,
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.grey700)),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTxnItem(BuildContext context, dynamic tx) {
    final isDebit = tx.type == 'debit';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDebit
                  ? AppTheme.dangerColor.withOpacity(0.08)
                  : AppTheme.successColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isDebit
                  ? CupertinoIcons.arrow_up_right
                  : CupertinoIcons.arrow_down_left,
              color: isDebit ? AppTheme.dangerColor : AppTheme.successColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.description ?? 'Transaction',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  tx.transactionDate.toString().split(' ')[0],
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.grey500),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isDebit ? '-' : '+'}₹${(tx.amount ?? 0).toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDebit ? AppTheme.dangerColor : AppTheme.successColor,
                ),
              ),
              if (tx.isFlagged == true)
                const Text('⚠ Flagged',
                    style: TextStyle(
                        fontSize: 9, color: AppTheme.warningColor)),
            ],
          ),
        ],
      ),
    );
  }
}
