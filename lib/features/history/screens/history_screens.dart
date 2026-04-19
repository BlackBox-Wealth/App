import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Transaction History Screen - View all transactions
class TransactionHistoryScreen extends ConsumerStatefulWidget {
  const TransactionHistoryScreen();

  @override
  ConsumerState<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState
    extends ConsumerState<TransactionHistoryScreen> {
  String _selectedFilter = 'All';
  String _searchQuery = '';
  late final TextEditingController _searchController;

  final List<TransactionItem> _allTransactions = [
    TransactionItem(
      id: '1',
      title: 'Salary Deposit',
      description: 'Monthly salary',
      amount: 5200.00,
      type: TransactionType.credit,
      category: 'Payroll',
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: TransactionStatus.completed,
      fromTo: 'Employer Inc.',
    ),
    TransactionItem(
      id: '2',
      title: 'Amazon Purchase',
      description: 'Electronics',
      amount: 234.50,
      type: TransactionType.debit,
      category: 'Shopping',
      date: DateTime.now().subtract(const Duration(days: 2)),
      status: TransactionStatus.completed,
      fromTo: 'Amazon',
    ),
    TransactionItem(
      id: '3',
      title: 'Transfer to John Smith',
      description: 'Payment',
      amount: 150.00,
      type: TransactionType.debit,
      category: 'Transfer',
      date: DateTime.now().subtract(const Duration(days: 3)),
      status: TransactionStatus.completed,
      fromTo: 'John Smith',
    ),
    TransactionItem(
      id: '4',
      title: 'Spotify Subscription',
      description: 'Monthly subscription',
      amount: 14.99,
      type: TransactionType.debit,
      category: 'Entertainment',
      date: DateTime.now().subtract(const Duration(days: 5)),
      status: TransactionStatus.completed,
      fromTo: 'Spotify',
    ),
    TransactionItem(
      id: '5',
      title: 'ATM Withdrawal',
      description: 'Cash withdrawal',
      amount: 200.00,
      type: TransactionType.debit,
      category: 'Cash',
      date: DateTime.now().subtract(const Duration(days: 7)),
      status: TransactionStatus.completed,
      fromTo: 'Chase ATM',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TransactionItem> get _filteredTransactions {
    var items = _allTransactions;

    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'Income') {
        items = items.where((t) => t.type == TransactionType.credit).toList();
      } else if (_selectedFilter == 'Expenses') {
        items = items.where((t) => t.type == TransactionType.debit).toList();
      }
    }

    if (_searchQuery.isNotEmpty) {
      items = items
          .where((t) =>
              t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              t.fromTo.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final totalIncome = _allTransactions
        .where((t) => t.type == TransactionType.credit)
        .fold<double>(0, (sum, t) => sum + t.amount);

    final totalExpenses = _allTransactions
        .where((t) => t.type == TransactionType.debit)
        .fold<double>(0, (sum, t) => sum + t.amount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Stats
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('Income', '\$${totalIncome.toStringAsFixed(2)}',
                    Colors.green),
                _buildStatCard('Expenses',
                    '\$${totalExpenses.toStringAsFixed(2)}', Colors.red),
              ],
            ),
          ),

          // Search and Filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search transactions',
                prefixIcon: const Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Filter tabs
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Income', 'Expenses'].map((filter) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter),
                    selected: _selectedFilter == filter,
                    onSelected: (selected) {
                      setState(() => _selectedFilter = filter);
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          // Transactions list
          Expanded(
            child: _filteredTransactions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long,
                            size: 48, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        const Text('No transactions found'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = _filteredTransactions[index];
                      return _buildTransactionTile(transaction);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14, color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(TransactionItem transaction) {
    final isCredit = transaction.type == TransactionType.credit;
    final color = isCredit ? Colors.green : Colors.red;
    final icon = isCredit ? Icons.arrow_downward : Icons.arrow_upward;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  transaction.fromTo,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isCredit ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
                style: TextStyle(fontWeight: FontWeight.bold, color: color),
              ),
              Text(
                _formatDate(transaction.date),
                style: TextStyle(color: Colors.grey[600], fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}

/// Deposits History Screen - View deposit and savings history
class DepositsHistoryScreen extends ConsumerStatefulWidget {
  const DepositsHistoryScreen();

  @override
  ConsumerState<DepositsHistoryScreen> createState() =>
      _DepositsHistoryScreenState();
}

class _DepositsHistoryScreenState extends ConsumerState<DepositsHistoryScreen> {
  final List<Deposit> _deposits = [
    Deposit(
      id: '1',
      name: 'Tech Fund FD',
      amount: 10000.00,
      rate: 5.25,
      duration: 12,
      startDate: DateTime(2025, 12, 15),
      maturityDate: DateTime(2026, 12, 15),
      status: DepositStatus.active,
      estimatedAmount: 10552.50,
    ),
    Deposit(
      id: '2',
      name: 'Growth Savings',
      amount: 5000.00,
      rate: 4.75,
      duration: 6,
      startDate: DateTime(2026, 1, 15),
      maturityDate: DateTime(2026, 7, 15),
      status: DepositStatus.active,
      estimatedAmount: 5118.75,
    ),
    Deposit(
      id: '3',
      name: 'Emergency Fund',
      amount: 7500.00,
      rate: 5.00,
      duration: 12,
      startDate: DateTime(2025, 6, 15),
      maturityDate: DateTime(2026, 6, 15),
      status: DepositStatus.matured,
      estimatedAmount: 7906.25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final activeDeposits =
        _deposits.where((d) => d.status == DepositStatus.active).length;
    final totalDeposited =
        _deposits.fold<double>(0, (sum, d) => sum + d.amount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Deposits'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const CreateDepositScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Summary
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      '${_deposits.length}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const Text('Total Deposits',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '$activeDeposits',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.green),
                    ),
                    const Text('Active',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '\$${totalDeposited.toStringAsFixed(0)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const Text('Total Amount',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Deposits list
          const Text(
            'Your Deposits',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._deposits.map((deposit) => _buildDepositTile(deposit)),
        ],
      ),
    );
  }

  Widget _buildDepositTile(Deposit deposit) {
    final daysRemaining =
        deposit.maturityDate.difference(DateTime.now()).inDays;
    final progress =
        1 - (daysRemaining / deposit.duration / 30).clamp(0.0, 1.0);
    final statusColor =
        deposit.status == DepositStatus.active ? Colors.green : Colors.grey;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deposit.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\$${deposit.amount.toStringAsFixed(2)} @ ${deposit.rate}% p.a.',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      deposit.status == DepositStatus.active
                          ? 'Active'
                          : 'Matured',
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Maturity: ${_formatDate(deposit.maturityDate)}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.grey[200],
              valueColor:
                  AlwaysStoppedAnimation<Color>(statusColor.withOpacity(0.7)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Expected amount: \$${deposit.estimatedAmount.toStringAsFixed(2)}',
            style: TextStyle(color: Colors.grey[600], fontSize: 11),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}

/// Create Deposit Screen - Create new fixed deposit
class CreateDepositScreen extends ConsumerStatefulWidget {
  const CreateDepositScreen();

  @override
  ConsumerState<CreateDepositScreen> createState() =>
      _CreateDepositScreenState();
}

class _CreateDepositScreenState extends ConsumerState<CreateDepositScreen> {
  late final TextEditingController _amountController;
  int _selectedDuration = 12;
  String _selectedType = 'Fixed Deposit';
  double _expectedAmount = 0;

  final List<DepositOption> _options = [
    DepositOption(name: 'Fixed Deposit', rate: 5.25, minAmount: 1000),
    DepositOption(name: 'Recurring Deposit', rate: 4.75, minAmount: 500),
    DepositOption(name: 'Savings Account', rate: 3.5, minAmount: 100),
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _calculateAmount() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    final rate = _options.firstWhere((o) => o.name == _selectedType).rate;
    final years = _selectedDuration / 12;

    setState(() {
      _expectedAmount = amount * (1 + (rate / 100) * years);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Deposit'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Deposit Type',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          ..._options.map((option) {
            return RadioListTile(
              title: Text(option.name),
              subtitle:
                  Text('${option.rate}% p.a. • Min: \$${option.minAmount}'),
              value: option.name,
              groupValue: _selectedType,
              onChanged: (value) {
                setState(() => _selectedType = value ?? '');
                _calculateAmount();
              },
            );
          }),
          const SizedBox(height: 24),
          const Text(
            'Amount',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            onChanged: (_) => _calculateAmount(),
            decoration: InputDecoration(
              labelText: 'Amount',
              prefix: const Text('\$ '),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 24),
          const Text(
            'Duration (Months)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Slider(
            value: _selectedDuration.toDouble(),
            min: 6,
            max: 60,
            divisions: 18,
            label: '$_selectedDuration months',
            onChanged: (value) {
              setState(() => _selectedDuration = value.toInt());
              _calculateAmount();
            },
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Expected Amount',
                    style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Text(
                  '\$${_expectedAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  'After ${_selectedDuration} months at ${_options.firstWhere((o) => o.name == _selectedType).rate}% p.a.',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Deposit of \$${_amountController.text} created successfully',
                  ),
                ),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48)),
            child: const Text('Create Deposit'),
          ),
        ],
      ),
    );
  }
}

// Models
enum DepositStatus { active, matured, cancelled }

class Deposit {
  final String id;
  final String name;
  final double amount;
  final double rate;
  final int duration;
  final DateTime startDate;
  final DateTime maturityDate;
  final DepositStatus status;
  final double estimatedAmount;

  Deposit({
    required this.id,
    required this.name,
    required this.amount,
    required this.rate,
    required this.duration,
    required this.startDate,
    required this.maturityDate,
    required this.status,
    required this.estimatedAmount,
  });
}

class DepositOption {
  final String name;
  final double rate;
  final double minAmount;

  DepositOption({
    required this.name,
    required this.rate,
    required this.minAmount,
  });
}

class TransactionItem {
  final String id;
  final String title;
  final String description;
  final double amount;
  final TransactionType type;
  final String category;
  final DateTime date;
  final TransactionStatus status;
  final String fromTo;

  TransactionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    required this.status,
    required this.fromTo,
  });
}

enum TransactionType { credit, debit }

enum TransactionStatus { pending, completed, failed }
