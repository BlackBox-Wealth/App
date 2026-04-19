import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Link Bank Account Screen - Connect external bank account
class LinkBankAccountScreen extends ConsumerStatefulWidget {
  const LinkBankAccountScreen();

  @override
  ConsumerState<LinkBankAccountScreen> createState() =>
      _LinkBankAccountScreenState();
}

class _LinkBankAccountScreenState extends ConsumerState<LinkBankAccountScreen> {
  int _currentStep = 0;
  late final TextEditingController _accountNumberController;
  late final TextEditingController _routingNumberController;
  late final TextEditingController _accountHolderController;
  String _selectedAccountType = 'Checking';
  String _selectedBank = '';
  bool _termsAccepted = false;

  final List<String> _bankOptions = [
    'Chase',
    'Bank of America',
    'Wells Fargo',
    'Citibank',
    'Capital One',
    'US Bank',
    'PNC Bank',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _accountNumberController = TextEditingController();
    _routingNumberController = TextEditingController();
    _accountHolderController = TextEditingController();
  }

  @override
  void dispose() {
    _accountNumberController.dispose();
    _routingNumberController.dispose();
    _accountHolderController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Bank Account'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Step indicator
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                4,
                (index) => _buildStepIndicator(index),
              ),
            ),
          ),
          // Divider
          Divider(color: Colors.grey[300]),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildCurrentStep(),
            ),
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentStep > 0)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                    ),
                    onPressed: _previousStep,
                    child: const Text('Back'),
                  )
                else
                  const SizedBox(width: 100),
                ElevatedButton(
                  onPressed: _currentStep < 3 ? _nextStep : null,
                  child: Text(_currentStep == 3 ? 'Complete' : 'Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int index) {
    final isCompleted = index < _currentStep;
    final isActive = index == _currentStep;

    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isActive || isCompleted
                ? AppTheme.primaryColor
                : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white)
                : Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: isActive || isCompleted
                          ? Colors.white
                          : Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        const Text('Step', style: TextStyle(fontSize: 10)),
      ],
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildStep0SelectBank();
      case 1:
        return _buildStep1AccountDetails();
      case 2:
        return _buildStep2Verification();
      case 3:
        return _buildStep3Review();
      default:
        return const SizedBox();
    }
  }

  Widget _buildStep0SelectBank() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Your Bank',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text('Search or select from our supported banks:'),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search bank...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 16),
        ..._bankOptions.map(
          (bank) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              title: Text(bank),
              value: _selectedBank == bank,
              onChanged: (value) {
                setState(() => _selectedBank = value! ? bank : '');
              },
              tileColor: _selectedBank == bank
                  ? AppTheme.primaryColor.withOpacity(0.1)
                  : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep1AccountDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Account Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _accountHolderController,
          decoration: InputDecoration(
            labelText: 'Account Holder Name',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _selectedAccountType,
          decoration: InputDecoration(
            labelText: 'Account Type',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          items: ['Checking', 'Savings', 'Money Market']
              .map((type) => DropdownMenuItem(value: type, child: Text(type)))
              .toList(),
          onChanged: (value) {
            setState(() => _selectedAccountType = value!);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _routingNumberController,
          decoration: InputDecoration(
            labelText: 'Routing Number',
            hintText: '000000000',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _accountNumberController,
          decoration: InputDecoration(
            labelText: 'Account Number',
            hintText: 'XXXX XXXX XXXX 0000',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          keyboardType: TextInputType.number,
          obscureText: true,
        ),
      ],
    );
  }

  Widget _buildStep2Verification() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Verify Your Account',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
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
              const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Two micro-deposits will be sent to your account'),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'We\'ll deposit two small amounts (less than \$1 each) into your linked account. You\'ll need to verify the exact amounts to confirm your account.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              const Text(
                'This typically takes 1-2 business days.',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Alternatively, verify with e-Auth:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.security),
          label: const Text('Connect Bank Account'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            backgroundColor: AppTheme.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStep3Review() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Review & Confirm',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildReviewRow('Bank', _selectedBank),
              Divider(color: Colors.grey[300]),
              _buildReviewRow('Account Holder', _accountHolderController.text),
              Divider(color: Colors.grey[300]),
              _buildReviewRow('Account Type', _selectedAccountType),
              Divider(color: Colors.grey[300]),
              _buildReviewRow('Routing Number',
                  '****${_routingNumberController.text.substring(max(0, _routingNumberController.text.length - 4))}'),
              Divider(color: Colors.grey[300]),
              _buildReviewRow('Account Number',
                  '****${_accountNumberController.text.substring(max(0, _accountNumberController.text.length - 4))}'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        CheckboxListTile(
          value: _termsAccepted,
          onChanged: (value) {
            setState(() => _termsAccepted = value!);
          },
          title: const Text('I agree to the Terms & Conditions'),
          subtitle: const Text(
              'This account will be linked for transfers and ACH payments'),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _termsAccepted
              ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Account linking initiated. Check email for verification steps.')),
                  );
                  Navigator.pop(context);
                }
              : null,
          style:
              ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: const Text('Confirm & Link Account'),
        ),
      ],
    );
  }

  Widget _buildReviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

/// Account Statements Screen - Download and view bank statements
class AccountStatementsScreen extends ConsumerStatefulWidget {
  final String accountId;
  final String accountName;

  const AccountStatementsScreen({
    required this.accountId,
    required this.accountName,
  });

  @override
  ConsumerState<AccountStatementsScreen> createState() =>
      _AccountStatementsScreenState();
}

class _AccountStatementsScreenState
    extends ConsumerState<AccountStatementsScreen> {
  String _selectedFormat = 'PDF';
  final List<StatementItem> _statements = [
    StatementItem(
      month: 'March 2026',
      period: 'Mar 1 - Mar 31, 2026',
      downloadedAt: DateTime.now(),
      size: '2.5 MB',
      transactions: 156,
    ),
    StatementItem(
      month: 'February 2026',
      period: 'Feb 1 - Feb 28, 2026',
      downloadedAt: DateTime(2026, 3, 1),
      size: '2.3 MB',
      transactions: 142,
    ),
    StatementItem(
      month: 'January 2026',
      period: 'Jan 1 - Jan 31, 2026',
      downloadedAt: DateTime(2026, 2, 1),
      size: '2.8 MB',
      transactions: 168,
    ),
    StatementItem(
      month: 'December 2025',
      period: 'Dec 1 - Dec 31, 2025',
      downloadedAt: DateTime(2026, 1, 1),
      size: '3.1 MB',
      transactions: 182,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Statements'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter and export
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account: ${widget.accountName}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedFormat,
                        decoration: InputDecoration(
                          labelText: 'Format',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        items: ['PDF', 'CSV', 'Excel']
                            .map((format) => DropdownMenuItem(
                                  value: format,
                                  child: Text(format),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedFormat = value!);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.download),
                      label: const Text('Export All'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(color: Colors.grey[300]),
          // Statements list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _statements.length,
              itemBuilder: (context, index) {
                final statement = _statements[index];
                return _buildStatementTile(statement);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatementTile(StatementItem statement) {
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statement.month,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    statement.period,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
              Icon(Icons.file_present, color: Colors.grey[400]),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${statement.transactions} transactions • ${statement.size}',
              style: TextStyle(color: Colors.grey[700], fontSize: 11),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Available since ${_formatDate(statement.downloadedAt)}',
                style: TextStyle(color: Colors.grey[600], fontSize: 11),
              ),
              PopupMenuButton(
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: const Text('Download'),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Downloading ${statement.month} statement as $_selectedFormat',
                          ),
                        ),
                      );
                    },
                  ),
                  PopupMenuItem(
                    child: const Text('View'),
                    onTap: () {},
                  ),
                  PopupMenuItem(
                    child: const Text('Share'),
                    onTap: () {},
                  ),
                ],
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

/// Account Settings Screen - Manage account preferences
class AccountSettingsScreen extends ConsumerStatefulWidget {
  final String accountId;
  final String accountName;

  const AccountSettingsScreen({
    required this.accountId,
    required this.accountName,
  });

  @override
  ConsumerState<AccountSettingsScreen> createState() =>
      _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends ConsumerState<AccountSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _lowBalanceAlerts = true;
  bool _largeTransactionAlerts = true;
  bool _monthlyStatements = true;
  String _lowBalanceThreshold = '\$1000';
  String _largeTransactionThreshold = '\$5000';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Settings'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.accountName,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  'Account ID: ${widget.accountId}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Notifications Section
          const Text(
            'Notifications',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          SwitchListTile(
            title: const Text('All Notifications'),
            subtitle: const Text('Enable all account alerts'),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() => _notificationsEnabled = value);
            },
          ),

          SwitchListTile(
            title: const Text('Low Balance Alerts'),
            subtitle: const Text('When balance drops below \$1000'),
            value: _lowBalanceAlerts,
            onChanged: _notificationsEnabled
                ? (value) => setState(() => _lowBalanceAlerts = value)
                : null,
          ),

          SwitchListTile(
            title: const Text('Large Transaction Alerts'),
            subtitle: const Text('For transactions over \$5000'),
            value: _largeTransactionAlerts,
            onChanged: _notificationsEnabled
                ? (value) => setState(() => _largeTransactionAlerts = value)
                : null,
          ),

          SwitchListTile(
            title: const Text('Monthly Statements'),
            subtitle: const Text('Receive via email'),
            value: _monthlyStatements,
            onChanged: _notificationsEnabled
                ? (value) => setState(() => _monthlyStatements = value)
                : null,
          ),

          const SizedBox(height: 24),

          // Alert Thresholds
          const Text(
            'Alert Thresholds',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: _lowBalanceThreshold,
            decoration: InputDecoration(
              labelText: 'Low Balance Threshold',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            items: ['\$500', '\$1000', '\$2500', '\$5000']
                .map((threshold) => DropdownMenuItem(
                      value: threshold,
                      child: Text(threshold),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() => _lowBalanceThreshold = value!);
            },
          ),

          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: _largeTransactionThreshold,
            decoration: InputDecoration(
              labelText: 'Large Transaction Threshold',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            items: ['\$1000', '\$2500', '\$5000', '\$10000']
                .map((threshold) => DropdownMenuItem(
                      value: threshold,
                      child: Text(threshold),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() => _largeTransactionThreshold = value!);
            },
          ),

          const SizedBox(height: 24),

          // Dangerous Zone
          const Text(
            'Danger Zone',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14, color: Colors.red),
          ),
          const SizedBox(height: 12),

          OutlinedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Unlink Account?'),
                  content: const Text(
                    'This will remove the account from SecureWealth. You can re-link it later.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Account unlinked successfully')),
                        );
                      },
                      child: const Text('Unlink',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              minimumSize: const Size.fromHeight(48),
            ),
            child: const Text('Unlink Account',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class StatementItem {
  final String month;
  final String period;
  final DateTime downloadedAt;
  final String size;
  final int transactions;

  StatementItem({
    required this.month,
    required this.period,
    required this.downloadedAt,
    required this.size,
    required this.transactions,
  });
}
