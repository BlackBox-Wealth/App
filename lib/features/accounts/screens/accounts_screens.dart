import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Account Model
class AccountModel {
  final String id;
  final String accountNumber;
  final String bankName;
  final String accountType;
  final double balance;
  final String accountHolder;
  final bool isActive;
  final String? accountIcon;
  final DateTime openedDate;

  AccountModel({
    required this.id,
    required this.accountNumber,
    required this.bankName,
    required this.accountType,
    required this.balance,
    required this.accountHolder,
    required this.isActive,
    this.accountIcon,
    required this.openedDate,
  });
}

// ==================== MOCK DATA ====================

class _MockAccountsData {
  static final accounts = [
    AccountModel(
      id: '1',
      accountNumber: '1234****5678',
      bankName: 'HDFC Bank',
      accountType: 'Savings Account',
      balance: 125000.50,
      accountHolder: 'John Doe',
      isActive: true,
      accountIcon: '🏦',
      openedDate: DateTime(2020, 1, 15),
    ),
    AccountModel(
      id: '2',
      accountNumber: '8765****4321',
      bankName: 'ICICI Bank',
      accountType: 'Current Account',
      balance: 750000.00,
      accountHolder: 'John Doe',
      isActive: true,
      accountIcon: '💼',
      openedDate: DateTime(2019, 6, 20),
    ),
    AccountModel(
      id: '3',
      accountNumber: '5432****1098',
      bankName: 'Axis Bank',
      accountType: 'Savings Account',
      balance: 45000.75,
      accountHolder: 'John Doe',
      isActive: false,
      accountIcon: '🏦',
      openedDate: DateTime(2021, 3, 10),
    ),
  ];

  static final accountTransactions = [
    {
      'id': '1',
      'description': 'Salary Credit',
      'amount': 500000.00,
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'type': 'credit',
      'icon': '💰',
      'refNo': 'REF001234567',
    },
    {
      'id': '2',
      'description': 'Coffee at Starbucks',
      'amount': 450.00,
      'date': DateTime.now().subtract(const Duration(hours: 3)),
      'type': 'debit',
      'icon': '☕',
      'refNo': 'TXN989765432',
    },
    {
      'id': '3',
      'description': 'Netflix Subscription',
      'amount': 649.00,
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'type': 'debit',
      'icon': '🎬',
      'refNo': 'SUB234567891',
    },
    {
      'id': '4',
      'description': 'Electricity Bill Payment',
      'amount': 2500.00,
      'date': DateTime.now().subtract(const Duration(days: 5)),
      'type': 'debit',
      'icon': '⚡',
      'refNo': 'BILL567891234',
    },
    {
      'id': '5',
      'description': 'ATM Withdrawal',
      'amount': 10000.00,
      'date': DateTime.now().subtract(const Duration(days: 7)),
      'type': 'debit',
      'icon': '💵',
      'refNo': 'ATM123456789',
    },
  ];

  static const accountStatuses = [
    'All Transactions',
    'Credits',
    'Debits',
    'Pending',
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Account Card Widget
class AccountCard extends StatelessWidget {
  final AccountModel account;
  final VoidCallback onTap;

  const AccountCard({
    required this.account,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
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
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.bankName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: UIConstants.spacing4),
                    Text(
                      account.accountType,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppTheme.grey600,
                          ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: account.isActive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: Text(
                    account.isActive ? 'Active' : 'Inactive',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: account.isActive ? Colors.green : Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.accountNumber,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppTheme.grey600,
                            letterSpacing: 1,
                          ),
                    ),
                    const SizedBox(height: UIConstants.spacing8),
                    Text(
                      '₹${account.balance.toStringAsFixed(2)}',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                    ),
                  ],
                ),
                Text(
                  account.accountIcon ?? '🏦',
                  style: const TextStyle(fontSize: 40),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Transaction Filter Chip
class TransactionFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const TransactionFilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
          vertical: UIConstants.spacing8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.grey200,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected ? Colors.white : AppTheme.grey600,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}

/// Transaction List Item
class TransactionListItem extends StatelessWidget {
  final String description;
  final double amount;
  final DateTime date;
  final String type;
  final String icon;
  final String refNo;
  final VoidCallback onTap;

  const TransactionListItem({
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.icon,
    required this.refNo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDebit = type == 'debit';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: UIConstants.spacing8),
        padding: const EdgeInsets.all(UIConstants.spacing12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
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
                child: Text(icon, style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: UIConstants.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing2),
                  Text(
                    refNo,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.grey600,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isDebit ? '-' : '+'}₹${amount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDebit ? Colors.red : Colors.green,
                      ),
                ),
                const SizedBox(height: UIConstants.spacing2),
                Text(
                  _formatDate(date),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.grey600,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}

// ==================== ACCOUNTS LIST SCREEN ====================

/// Accounts List Screen - Display all user accounts
class AccountsListScreen extends ConsumerStatefulWidget {
  const AccountsListScreen();

  @override
  ConsumerState<AccountsListScreen> createState() => _AccountsListScreenState();
}

class _AccountsListScreenState extends ConsumerState<AccountsListScreen> {
  late List<AccountModel> _accounts;

  @override
  void initState() {
    super.initState();
    _accounts = _MockAccountsData.accounts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('My Accounts'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_outlined),
            onPressed: _showAddAccountDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Balance Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(UIConstants.spacing20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryColor,
                    AppTheme.primaryColor.withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Balance',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  Text(
                    '₹${_calculateTotalBalance().toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  Text(
                    'Across ${_accounts.length} accounts',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Accounts List
            Text(
              'Your Accounts',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing12),
            ..._accounts.map(
              (account) => AccountCard(
                account: account,
                onTap: () => _navigateToAccountDetails(account),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
          ],
        ),
      ),
    );
  }

  double _calculateTotalBalance() {
    return _accounts.fold(0.0, (sum, account) => sum + account.balance);
  }

  void _navigateToAccountDetails(AccountModel account) {
    context.push('/account-details/${account.id}', extra: account);
  }

  void _showAddAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Link New Account'),
        content: const Text('Account linking functionality coming soon'),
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

// ==================== ACCOUNT DETAILS SCREEN ====================

/// Account Details Screen - Show account transactions and details
class AccountDetailsScreen extends ConsumerStatefulWidget {
  final String accountId;
  final AccountModel? account;

  const AccountDetailsScreen({
    required this.accountId,
    this.account,
  });

  @override
  ConsumerState<AccountDetailsScreen> createState() =>
      _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends ConsumerState<AccountDetailsScreen> {
  late String _selectedFilter;
  late List<Map<String, dynamic>> _filteredTransactions;
  late AccountModel _account;

  @override
  void initState() {
    super.initState();
    _selectedFilter = 'All Transactions';
    _account = widget.account ?? _MockAccountsData.accounts[0];
    _applyFilter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Account Details'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_outlined),
            onPressed: _showMoreOptions,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Header Card
            Container(
              margin: const EdgeInsets.all(UIConstants.spacing16),
              padding: const EdgeInsets.all(UIConstants.spacing20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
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
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _account.bankName,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: UIConstants.spacing4),
                          Text(
                            _account.accountType,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppTheme.grey600),
                          ),
                        ],
                      ),
                      Text(
                        _account.accountIcon ?? '🏦',
                        style: const TextStyle(fontSize: 40),
                      ),
                    ],
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  Text(
                    _account.accountNumber,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.grey600,
                          letterSpacing: 1,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  Text(
                    '₹${_account.balance.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => context.go('/transfer'),
                          icon: const Icon(Icons.send, size: 18),
                          label: const Text('Transfer'),
                        ),
                      ),
                      const SizedBox(width: UIConstants.spacing12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showAccountInfo,
                          icon: const Icon(Icons.info_outlined, size: 18),
                          label: const Text('Details'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Filters
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Transactions',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _MockAccountsData.accountStatuses.map((status) {
                        final isSelected = _selectedFilter == status;
                        return Padding(
                          padding: const EdgeInsets.only(
                              right: UIConstants.spacing8),
                          child: TransactionFilterChip(
                            label: status,
                            isSelected: isSelected,
                            onSelected: () => _updateFilter(status),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),

            // Transaction List
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing16,
              ),
              child: Column(
                children: _filteredTransactions.isEmpty
                    ? [
                        Container(
                          padding: const EdgeInsets.all(UIConstants.spacing32),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Icon(
                                Icons.receipt_long_outlined,
                                size: 48,
                                color: AppTheme.grey400,
                              ),
                              const SizedBox(height: UIConstants.spacing12),
                              Text(
                                'No transactions',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppTheme.grey600),
                              ),
                            ],
                          ),
                        ),
                      ]
                    : _filteredTransactions
                        .map(
                          (txn) => TransactionListItem(
                            description: txn['description'] as String,
                            amount: txn['amount'] as double,
                            date: txn['date'] as DateTime,
                            type: txn['type'] as String,
                            icon: txn['icon'] as String,
                            refNo: txn['refNo'] as String,
                            onTap: () => _showTransactionDetails(txn),
                          ),
                        )
                        .toList(),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
          ],
        ),
      ),
    );
  }

  void _applyFilter() {
    final allTxns = _MockAccountsData.accountTransactions;
    switch (_selectedFilter) {
      case 'Credits':
        _filteredTransactions =
            allTxns.where((t) => t['type'] == 'credit').toList();
        break;
      case 'Debits':
        _filteredTransactions =
            allTxns.where((t) => t['type'] == 'debit').toList();
        break;
      case 'Pending':
        _filteredTransactions = [];
        break;
      default:
        _filteredTransactions = allTxns;
    }
  }

  void _updateFilter(String newFilter) {
    setState(() {
      _selectedFilter = newFilter;
      _applyFilter();
    });
  }

  void _showAccountInfo() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(UIConstants.spacing20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Account Information',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing16),
            _buildInfoRow('Account Holder', _account.accountHolder),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Account Number', _account.accountNumber),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Account Type', _account.accountType),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Bank Name', _account.bankName),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Status', _account.isActive ? 'Active' : 'Inactive'),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow(
              'Opened Date',
              '${_account.openedDate.day}/${_account.openedDate.month}/${_account.openedDate.year}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: AppTheme.grey600),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _showTransactionDetails(Map<String, dynamic> txn) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(UIConstants.spacing20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Transaction Details',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing16),
            _buildInfoRow('Description', txn['description'] as String),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow(
              'Amount',
              '${txn['type'] == 'debit' ? '-' : '+'}₹${(txn['amount'] as double).toStringAsFixed(2)}',
            ),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Reference No', txn['refNo'] as String),
            const SizedBox(height: UIConstants.spacing12),
            _buildInfoRow('Date', _formatTxnDate(txn['date'] as DateTime)),
          ],
        ),
      ),
    );
  }

  String _formatTxnDate(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(UIConstants.spacing20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('Download Statement'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Statement downloaded')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Account Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outlined, color: Colors.red),
              title: const Text('Link Account',
                  style: TextStyle(color: Colors.red)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
