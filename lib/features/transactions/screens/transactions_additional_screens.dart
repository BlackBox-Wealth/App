import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Beneficiary Management Screen - Add, edit, remove beneficiaries
class BeneficiaryManagementScreen extends ConsumerStatefulWidget {
  const BeneficiaryManagementScreen();

  @override
  ConsumerState<BeneficiaryManagementScreen> createState() =>
      _BeneficiaryManagementScreenState();
}

class _BeneficiaryManagementScreenState
    extends ConsumerState<BeneficiaryManagementScreen> {
  final List<Beneficiary> _beneficiaries = [
    Beneficiary(
      id: '1',
      name: 'John Smith',
      accountNumber: '****1234',
      bankName: 'Chase Bank',
      accountType: 'Checking',
      isVerified: true,
      addedDate: DateTime.now().subtract(const Duration(days: 30)),
      relationship: 'Friend',
    ),
    Beneficiary(
      id: '2',
      name: 'Sarah Johnson',
      accountNumber: '****5678',
      bankName: 'Bank of America',
      accountType: 'Savings',
      isVerified: true,
      addedDate: DateTime.now().subtract(const Duration(days: 15)),
      relationship: 'Family',
    ),
    Beneficiary(
      id: '3',
      name: 'Mike Davis',
      accountNumber: '****9012',
      bankName: 'Wells Fargo',
      accountType: 'Checking',
      isVerified: false,
      addedDate: DateTime.now().subtract(const Duration(days: 2)),
      relationship: 'Colleague',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final verifiedCount = _beneficiaries.where((b) => b.isVerified).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beneficiaries'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddBeneficiaryDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats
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
                      '${_beneficiaries.length}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const Text('Total',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '$verifiedCount',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.green),
                    ),
                    const Text('Verified',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '${_beneficiaries.length - verifiedCount}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.orange),
                    ),
                    const Text('Pending',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Beneficiary List
          const Text(
            'My Beneficiaries',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._beneficiaries.asMap().entries.map((entry) {
            final index = entry.key;
            final beneficiary = entry.value;
            return _buildBeneficiaryTile(beneficiary, index);
          }),
        ],
      ),
    );
  }

  Widget _buildBeneficiaryTile(Beneficiary beneficiary, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                child: Text(beneficiary.name[0]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          beneficiary.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 8),
                        if (beneficiary.isVerified)
                          const Icon(Icons.check_circle,
                              color: Colors.green, size: 16)
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.orange[100],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Pending',
                              style:
                                  TextStyle(fontSize: 10, color: Colors.orange),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      beneficiary.bankName,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    Text(
                      beneficiary.accountNumber,
                      style: TextStyle(color: Colors.grey[500], fontSize: 11),
                    ),
                  ],
                ),
              ),
              PopupMenuButton(
                itemBuilder: (context) => [
                  PopupMenuItem(
                    onTap: () {},
                    child: const Text('Edit'),
                  ),
                  PopupMenuItem(
                    onTap: () {
                      setState(() {
                        _beneficiaries.removeAt(index);
                      });
                    },
                    child: const Text('Remove',
                        style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddBeneficiaryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Beneficiary'),
        content: const Text('Feature to add new beneficiary coming soon'),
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

/// Bill Payments Screen - Pay bills and utility payments
class BillPaymentsScreen extends ConsumerStatefulWidget {
  const BillPaymentsScreen();

  @override
  ConsumerState<BillPaymentsScreen> createState() => _BillPaymentsScreenState();
}

class _BillPaymentsScreenState extends ConsumerState<BillPaymentsScreen> {
  final List<Bill> _bills = [
    Bill(
      id: '1',
      biller: 'Electric Company',
      status: BillStatus.pending,
      amount: 145.50,
      dueDate: DateTime.now().add(const Duration(days: 5)),
      accountNumber: '****5432',
      category: 'Utilities',
    ),
    Bill(
      id: '2',
      biller: 'Internet Provider',
      status: BillStatus.paid,
      amount: 79.99,
      dueDate: DateTime.now().subtract(const Duration(days: 3)),
      accountNumber: '****6789',
      category: 'Internet',
    ),
    Bill(
      id: '3',
      biller: 'Water Department',
      status: BillStatus.pending,
      amount: 58.25,
      dueDate: DateTime.now().add(const Duration(days: 12)),
      accountNumber: '****7890',
      category: 'Utilities',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalDue = _bills
        .where((b) => b.status == BillStatus.pending)
        .fold<double>(0, (sum, bill) => sum + bill.amount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Payments'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Total Due Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFFFF6B6B),
                  const Color(0xFFFF6B6B).withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Due',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${totalDue.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Quick Actions
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Bill'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Schedule'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Bills List
          const Text(
            'Your Bills',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._bills.map((bill) => _buildBillTile(bill)),
        ],
      ),
    );
  }

  Widget _buildBillTile(Bill bill) {
    final statusColor =
        bill.status == BillStatus.paid ? Colors.green : Colors.orange;
    final statusLabel = bill.status == BillStatus.paid ? 'Paid' : 'Pending';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: statusColor.withOpacity(0.1),
            child: Icon(Icons.receipt_long, color: statusColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bill.biller,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Due: ${_formatDate(bill.dueDate)}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${bill.amount.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                statusLabel,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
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

/// Request Money Screen - Request funds from contacts
class RequestMoneyScreen extends ConsumerStatefulWidget {
  const RequestMoneyScreen();

  @override
  ConsumerState<RequestMoneyScreen> createState() => _RequestMoneyScreenState();
}

class _RequestMoneyScreenState extends ConsumerState<RequestMoneyScreen> {
  late final TextEditingController _amountController;
  late final TextEditingController _messageController;
  String _selectedRecipient = '';
  final List<String> _recipients = [
    'John Smith',
    'Sarah Johnson',
    'Mike Davis',
    'Emma Wilson'
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Money'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Who are you requesting from?',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _selectedRecipient.isEmpty ? null : _selectedRecipient,
            decoration: InputDecoration(
              labelText: 'Select Person',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              hintText: 'Choose contact',
            ),
            items: _recipients
                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                .toList(),
            onChanged: (value) {
              setState(() => _selectedRecipient = value ?? '');
            },
          ),
          const SizedBox(height: 24),
          const Text(
            'How much do you want to request?',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            decoration: InputDecoration(
              labelText: 'Amount',
              prefix: const Text('\$ '),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              hintText: '0.00',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 24),
          const Text(
            'Add a note (optional)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _messageController,
            decoration: InputDecoration(
              labelText: 'Message',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              hintText: 'Add a note about this request',
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _selectedRecipient.isNotEmpty &&
                    _amountController.text.isNotEmpty
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Request of \$${_amountController.text} sent to $_selectedRecipient',
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  }
                : null,
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48)),
            child: const Text('Send Request'),
          ),
        ],
      ),
    );
  }
}

/// Split Bills Screen - Split expenses with friends
class SplitBillsScreen extends ConsumerStatefulWidget {
  const SplitBillsScreen();

  @override
  ConsumerState<SplitBillsScreen> createState() => _SplitBillsScreenState();
}

class _SplitBillsScreenState extends ConsumerState<SplitBillsScreen> {
  final List<SplitBill> _splitBills = [
    SplitBill(
      id: '1',
      title: 'Dinner at Restaurant',
      totalAmount: 125.50,
      members: ['You', 'John Smith', 'Sarah Johnson', 'Mike Davis'],
      yourShare: 31.38,
      status: SplitBillStatus.settled,
      createdDate: DateTime.now().subtract(const Duration(days: 5)),
    ),
    SplitBill(
      id: '2',
      title: 'Weekend Trip',
      totalAmount: 450.00,
      members: ['You', 'John Smith', 'Sarah Johnson'],
      yourShare: 150.00,
      status: SplitBillStatus.pending,
      createdDate: DateTime.now().subtract(const Duration(days: 2)),
    ),
    SplitBill(
      id: '3',
      title: 'Groceries',
      totalAmount: 89.75,
      members: ['You', 'Sarah Johnson'],
      yourShare: 44.88,
      status: SplitBillStatus.pending,
      createdDate: DateTime.now().subtract(const Duration(hours: 4)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pendingAmount = _splitBills
        .where((b) => b.status == SplitBillStatus.pending)
        .fold<double>(0, (sum, bill) => sum + bill.yourShare);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Split Bills'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Summary Card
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
                    const Text('You Owe',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text(
                      '\$${pendingAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('Total Splits',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text(
                      '${_splitBills.length}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Your Splits',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          ..._splitBills.map((bill) => _buildSplitBillTile(bill)),
        ],
      ),
    );
  }

  Widget _buildSplitBillTile(SplitBill bill) {
    final isPending = bill.status == SplitBillStatus.pending;
    final statusColor = isPending ? Colors.orange : Colors.green;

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
                      bill.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${bill.members.length} people',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${bill.yourShare.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      isPending ? 'Pending' : 'Settled',
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Created ${_formatDate(bill.createdDate)}',
                style: TextStyle(color: Colors.grey[600], fontSize: 11),
              ),
              if (isPending)
                TextButton(
                  onPressed: () {},
                  child: const Text('Settle', style: TextStyle(fontSize: 12)),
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

// Models
class Beneficiary {
  final String id;
  final String name;
  final String accountNumber;
  final String bankName;
  final String accountType;
  final bool isVerified;
  final DateTime addedDate;
  final String relationship;

  Beneficiary({
    required this.id,
    required this.name,
    required this.accountNumber,
    required this.bankName,
    required this.accountType,
    required this.isVerified,
    required this.addedDate,
    required this.relationship,
  });
}

enum BillStatus { paid, pending, overdue }

class Bill {
  final String id;
  final String biller;
  final BillStatus status;
  final double amount;
  final DateTime dueDate;
  final String accountNumber;
  final String category;

  Bill({
    required this.id,
    required this.biller,
    required this.status,
    required this.amount,
    required this.dueDate,
    required this.accountNumber,
    required this.category,
  });
}

enum SplitBillStatus { pending, settled, cancelled }

class SplitBill {
  final String id;
  final String title;
  final double totalAmount;
  final List<String> members;
  final double yourShare;
  final SplitBillStatus status;
  final DateTime createdDate;

  SplitBill({
    required this.id,
    required this.title,
    required this.totalAmount,
    required this.members,
    required this.yourShare,
    required this.status,
    required this.createdDate,
  });
}
