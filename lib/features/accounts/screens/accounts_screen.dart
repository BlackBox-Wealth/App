import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/widgets/common_widgets.dart';

/// Accounts screen with filtering and account details
class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen();

  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  late String _selectedFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = 'All';
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsProvider);
    final netWorthAsync = ref.watch(netWorthProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Accounts'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddAccountDialog(context),
          ),
        ],
      ),
      body: accountsAsync.when(
        loading: () => const LoadingWidget(message: 'Loading accounts...'),
        error: (err, stack) => ErrorMessageWidget(
          message: 'Failed to load accounts',
          onRetry: () => ref.refresh(accountsProvider),
        ),
        data: (accounts) =>
            _buildAccountsList(context, ref, accounts, netWorthAsync),
      ),
    );
  }

  Widget _buildAccountsList(
    BuildContext context,
    WidgetRef ref,
    List<dynamic> accounts,
    AsyncValue<dynamic> netWorthAsync,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(accountsProvider);
        ref.refresh(netWorthProvider);
      },
      child: CustomScrollView(
        slivers: [
          // Header with net worth
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: netWorthAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
                data: (netWorth) => SecureWealthCard(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Balance',
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₹${(netWorth?.netWorth ?? 0 / 100000).toStringAsFixed(2)}L',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Across ${accounts.length} accounts',
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Filter Chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFilterChip(context, 'All', _selectedFilter == 'All'),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      'Savings',
                      _selectedFilter == 'Savings',
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      'Current',
                      _selectedFilter == 'Current',
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      'Deposits',
                      _selectedFilter == 'Deposits',
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Accounts List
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
                delegate: SliverChildBuilderDelegate((context, index) {
                  final account = accounts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildAccountCard(context, account, index),
                  );
                }, childCount: accounts.length),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label, bool isSelected) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() => _selectedFilter = label);
      },
      backgroundColor: AppTheme.grey100,
      selectedColor: AppTheme.primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppTheme.grey800,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildAccountCard(BuildContext context, dynamic account, int index) {
    return GestureDetector(
      onTap: () => _navigateToAccountDetails(context, account),
      child: SecureWealthCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.bankName,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(color: AppTheme.grey600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        account.accountType,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  status: account.status
                      .replaceAllMapped(RegExp(r'_'), (_) => ' ')
                      .toUpperCase(),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Account Number (Masked)
            Text(
              'A/C: ****${account.accountNumber.substring(account.accountNumber.length - 4)}',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
            ),

            const SizedBox(height: 12),

            // Balance Section
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Balance',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${account.availableBalance.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_forward, size: 16),
                    label: const Text('Transfer'),
                    onPressed: () => _navigateToTransfer(context, account),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.description, size: 16),
                    label: const Text('Statement'),
                    onPressed: () => _downloadStatement(context, account),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToAccountDetails(BuildContext context, dynamic account) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AccountDetailsScreen(account: account),
      ),
    );
  }

  void _navigateToTransfer(BuildContext context, dynamic account) {
    // Navigate to transfer flow
    // GoRouter.of(context).push('/transfer?fromAccountId=${account.id}');
  }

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
          'You can link accounts from any bank using UPI or account details.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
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

/// Account Details Screen showing transaction history and account options
class AccountDetailsScreen extends ConsumerWidget {
  final dynamic account;

  const AccountDetailsScreen({required this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(transactionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(account.bankName), elevation: 0),
      body: RefreshIndicator(
        onRefresh: () async => ref.refresh(transactionsProvider),
        child: CustomScrollView(
          slivers: [
            // Account Summary Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildAccountSummaryCard(context),
              ),
            ),

            // Account Options
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildAccountOptionsGrid(context),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Transaction History Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // Transaction History
            transactionsAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: SizedBox(height: 200, child: LoadingWidget()),
              ),
              error: (err, stack) => const SliverToBoxAdapter(
                child: SizedBox(
                  height: 200,
                  child: ErrorMessageWidget(
                    message: 'Failed to load transactions',
                  ),
                ),
              ),
              data: (transactions) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: transactions.isEmpty
                    ? SliverFillRemaining(
                        child: EmptyStateWidget(
                          title: 'No Transactions',
                          subtitle:
                              'Your account transactions will appear here',
                          icon: Icons.receipt_long_outlined,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final tx = transactions[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _buildTransactionItem(context, tx),
                          );
                        }, childCount: transactions.length),
                      ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountSummaryCard(BuildContext context) {
    return SecureWealthCard(
      backgroundColor: AppTheme.primaryColor,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Account Number',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Text(
            '****${account.accountNumber.substring(account.accountNumber.length - 4)}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Balance',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${account.availableBalance.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Account Type',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    account.accountType,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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

  Widget _buildAccountOptionsGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        _buildOptionButton(context, Icons.send_outlined, 'Send Money'),
        _buildOptionButton(context, Icons.call_received_outlined, 'Request'),
        _buildOptionButton(context, Icons.description_outlined, 'Statement'),
        _buildOptionButton(context, Icons.more_horiz, 'More'),
      ],
    );
  }

  Widget _buildOptionButton(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context, dynamic transaction) {
    return SecureWealthCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: Theme.of(context).textTheme.labelMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.transactionDate.toString().split(' ')[0],
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction.type == 'debit' ? '-' : '+'}₹${transaction.amount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: transaction.type == 'debit'
                          ? AppTheme.dangerColor
                          : AppTheme.successColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              if (transaction.isFlagged) const SizedBox(height: 2),
              if (transaction.isFlagged)
                const Row(
                  children: [
                    Icon(Icons.warning, size: 12, color: AppTheme.warningColor),
                    SizedBox(width: 2),
                    Text(
                      'Flagged',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.warningColor,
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
}
