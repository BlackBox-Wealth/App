import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/features/main_functionality/transactions/presentation/providers/transactions_provider.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/widgets/common_widgets.dart';

/// Money Transfer Screen with Risk Assessment
class TransferMoneyScreen extends ConsumerStatefulWidget {
  final dynamic fromAccount;

  const TransferMoneyScreen({this.fromAccount});

  @override
  ConsumerState<TransferMoneyScreen> createState() =>
      _TransferMoneyScreenState();
}

class _TransferMoneyScreenState extends ConsumerState<TransferMoneyScreen> {
  late final TextEditingController _amountController;
  late final TextEditingController _beneficiaryController;
  late final TextEditingController _remarkController;

  String? _selectedBeneficiary;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _beneficiaryController = TextEditingController();
    _remarkController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _beneficiaryController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  final beneficiariesAsync = const AsyncValue.data(<dynamic>[]);

    return Scaffold(
      appBar: AppBar(title: const Text('Transfer Money'), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // From Account Section
            _buildFromAccountSection(context),
            const SizedBox(height: 24),

            // To Account / Beneficiary Section
            _buildBeneficiarySection(context, beneficiariesAsync),
            const SizedBox(height: 24),

            // Amount Section
            _buildAmountSection(context),
            const SizedBox(height: 24),

            // Remark Section
            _buildRemarkSection(context),
            const SizedBox(height: 32),

            // Transfer Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Icon(Icons.arrow_forward),
                label: Text(
                  _isProcessing ? 'Processing...' : 'Review Transfer',
                  style: const TextStyle(fontSize: 16),
                ),
                onPressed: _isProcessing
                    ? null
                    : () => _initiateTransfer(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFromAccountSection(BuildContext context) {
    return WealthVaultCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'From Account',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.grey600),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.grey50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.grey200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.fromAccount?.bankName ?? 'Select Account',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'A/C: ****${widget.fromAccount?.accountNumber.substring(widget.fromAccount?.accountNumber.length - 4) ?? 'XXXX'}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                    ),
                  ],
                ),
                Text(
                  '₹${widget.fromAccount?.balance?.toStringAsFixed(2) ?? '0'}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBeneficiarySection(
    BuildContext context,
    AsyncValue<List<dynamic>> beneficiariesAsync,
  ) {
    return WealthVaultCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'To Beneficiary',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.grey600),
          ),
          const SizedBox(height: 12),
          beneficiariesAsync.when(
            loading: () => const SizedBox(
              height: 48,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (err, stack) => const SizedBox(
              height: 48,
              child: Center(child: Text('Failed to load beneficiaries')),
            ),
            data: (beneficiaries) {
              return DropdownButtonFormField<String>(
                isExpanded: true,
                value: _selectedBeneficiary,
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('Select beneficiary'),
                  ),
                  ...beneficiaries.map((b) {
                    return DropdownMenuItem(
                      value: b.id,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              b.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '****${b.accountNumber.substring(b.accountNumber.length - 4)}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  }),
                  const DropdownMenuItem(
                    value: 'new',
                    child: Row(
                      children: [
                        Icon(Icons.add, size: 16),
                        SizedBox(width: 8),
                        Text('Add New Beneficiary'),
                      ],
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() => _selectedBeneficiary = value);
                  if (value == 'new') {
                    _showAddBeneficiaryDialog(context);
                  }
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppTheme.grey50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAmountSection(BuildContext context) {
    return WealthVaultCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transfer Amount',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.grey600),
          ),
          const SizedBox(height: 8),
          CurrencyInputField(
            label: 'Amount',
            controller: _amountController,
            onChanged: (value) {
              setState(() {});
            },
          ),
          const SizedBox(height: 12),
          // Amount Suggestions
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [1000, 5000, 10000, 50000, 100000].map((amount) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: OutlinedButton(
                    onPressed: () {
                      _amountController.text = amount.toString();
                      setState(() {});
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    child: Text('₹${amount ~/ 1000}K'),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemarkSection(BuildContext context) {
    return WealthVaultCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Remark (Optional)',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.grey600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _remarkController,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Add a note for the transfer',
              filled: true,
              fillColor: AppTheme.grey50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.grey200),
              ),
              contentPadding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _initiateTransfer(BuildContext context, WidgetRef ref) async {
    if (_selectedBeneficiary == null || _selectedBeneficiary == 'new') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a beneficiary')),
      );
      return;
    }
    if (_amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter amount')),
      );
      return;
    }
    setState(() => _isProcessing = true);
    try {
      final amount = double.parse(_amountController.text);
      final ml = ref.read(mlRemoteDatasourceProvider);
      final fraudResult = await ml.fraudCheck(
        amount: amount,
        transactionType: 'debit',
        category: 'transfer',
        accountAgeDays: 30,
      );
      if (!mounted) return;
      setState(() => _isProcessing = false);
      _handleRiskAssessment(context, ref, amount, fraudResult);
    } catch (e) {
      setState(() => _isProcessing = false);
      if (mounted) _navigateToConfirmation(context, ref, double.tryParse(_amountController.text) ?? 0);
    }
  }

  void _handleRiskAssessment(
    BuildContext context,
    WidgetRef ref,
    double amount,
    dynamic risk,
  ) {
    final Map<String, dynamic> r = risk is Map<String, dynamic>
        ? risk
        : (risk is Map ? Map<String, dynamic>.from(risk) : {});
    final riskLevel = (r['risk_level'] ?? r['riskLevel'] ?? 'LOW').toString().toUpperCase();

    switch (riskLevel) {
      case 'LOW':
        _navigateToConfirmation(context, ref, amount);
        break;
      case 'MEDIUM':
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => SmartPauseDialog(
            durationSeconds: 30,
            onRetry: () {
              Navigator.pop(context);
              _navigateToConfirmation(context, ref, amount);
            },
            onCancel: () => Navigator.pop(context),
          ),
        );
        break;
      case 'HIGH':
        _showHighRiskDialog(context, r, amount, ref);
        break;
      case 'CRITICAL':
        _showBlockedDialog(context, r);
        break;
      default:
        _navigateToConfirmation(context, ref, amount);
    }
  }

  void _showHighRiskDialog(
    BuildContext context,
    Map<String, dynamic> risk,
    double amount,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Additional Verification Required'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _buildRiskFactorsDisplay(risk),
              const SizedBox(height: 16),
              Text('Why this verification?', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Text(
                risk['human_readable_reason']?.toString() ?? risk['reason']?.toString() ?? 'Unusual transfer pattern detected',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              if (risk['recommended_action'] != null) ...[
                Text(
                  'Recommended: ${risk['recommended_action']}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.infoColor),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.verified_user),
            label: const Text('VERIFY'),
            onPressed: () {
              Navigator.pop(dialogContext);
              _showVerificationOptions(context, ref, amount);
            },
          ),
        ],
      ),
    );
  }

  void _showBlockedDialog(BuildContext context, Map<String, dynamic> risk) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.block, color: AppTheme.dangerColor),
            SizedBox(width: 8),
            Text('Transfer Blocked'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This transfer has been blocked for your protection.',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              _buildRiskFactorsDisplay(risk),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.dangerColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.dangerColor),
                ),
                child: Text(
                  'Reason: ${risk['human_readable_reason']?.toString() ?? risk['reason']?.toString() ?? 'High-risk transfer pattern detected'}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.dangerColor),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Please contact our support team for assistance.',
                style: TextStyle(fontSize: 12, color: AppTheme.grey600),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CONTACT SUPPORT'),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskFactorsDisplay(Map<String, dynamic> risk) {
    final raw = risk['risk_factors'] ?? risk['riskFactors'];
    final factors = raw is List ? raw.map((e) => e.toString()).toList() : <String>[];
    if (factors.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Risk Factors:', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12)),
        const SizedBox(height: 8),
        ...factors.map((factor) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              const Icon(Icons.warning_amber, size: 14, color: AppTheme.warningColor),
              const SizedBox(width: 6),
              Expanded(child: Text(factor, style: const TextStyle(fontSize: 12))),
            ],
          ),
        )),
      ],
    );
  }

  void _showVerificationOptions(
    BuildContext context,
    WidgetRef ref,
    double amount,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose Verification Method',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.sms),
              title: const Text('OTP via SMS'),
              subtitle: const Text('Verify with One-Time Password'),
              onTap: () {
                Navigator.pop(bottomSheetContext);
                _verifyWithOtp(context, ref, amount);
              },
            ),
            ListTile(
              leading: const Icon(Icons.pin),
              title: const Text('MPIN'),
              subtitle: const Text('Enter your secure MPIN'),
              onTap: () {
                Navigator.pop(bottomSheetContext);
                _verifyWithMpin(context, ref, amount);
              },
            ),
            ListTile(
              leading: const Icon(Icons.fingerprint),
              title: const Text('Biometric'),
              subtitle: const Text('Use Face ID / Fingerprint'),
              onTap: () {
                Navigator.pop(bottomSheetContext);
                _verifyWithBiometric(context, ref, amount);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _verifyWithOtp(BuildContext context, WidgetRef ref, double amount) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP verification coming soon')),
    );
  }

  void _verifyWithMpin(BuildContext context, WidgetRef ref, double amount) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('MPIN verification coming soon')),
    );
  }

  void _verifyWithBiometric(
    BuildContext context,
    WidgetRef ref,
    double amount,
  ) {
    // In a real app, use local_auth package
    _navigateToConfirmation(context, ref, amount);
  }

  void _navigateToConfirmation(
    BuildContext context,
    WidgetRef ref,
    double amount,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TransferConfirmationScreen(
          fromAccount: widget.fromAccount,
          toAccountId: _selectedBeneficiary ?? '',
          amount: amount,
          remark: _remarkController.text,
        ),
      ),
    );
  }

  void _showAddBeneficiaryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add New Beneficiary'),
        content: const Text('Beneficiary addition flow coming soon'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CLOSE'),
          ),
        ],
      ),
    );
  }

}

/// Transfer Confirmation Screen
class TransferConfirmationScreen extends ConsumerStatefulWidget {
  final dynamic fromAccount;
  final String toAccountId;
  final double amount;
  final String remark;

  const TransferConfirmationScreen({
    required this.fromAccount,
    required this.toAccountId,
    required this.amount,
    required this.remark,
  });

  @override
  ConsumerState<TransferConfirmationScreen> createState() =>
      _TransferConfirmationScreenState();
}

class _TransferConfirmationScreenState
    extends ConsumerState<TransferConfirmationScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Transfer'), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Transfer Summary
            WealthVaultCard(
              backgroundColor: AppTheme.primaryColor.withOpacity(0.05),
              borderColor: AppTheme.primaryColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Transfer Summary',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildSummaryRow(
                    context,
                    'From Account',
                    '****${widget.fromAccount.accountNumber.substring(widget.fromAccount.accountNumber.length - 4)}',
                  ),
                  const SizedBox(height: 12),
                  _buildSummaryRow(
                    context,
                    'To Account',
                    widget.toAccountId.substring(0, 4) + '****',
                  ),
                  const SizedBox(height: 12),
                  _buildSummaryRow(
                    context,
                    'Amount',
                    '₹${widget.amount.toStringAsFixed(2)}',
                    highlight: true,
                  ),
                  if (widget.remark.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildSummaryRow(context, 'Remark', widget.remark),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Charges (if any)
            WealthVaultCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Charges',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No charges for this transfer',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.successColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Confirmation Checkbox
            Row(
              children: [
                Checkbox(value: true, onChanged: (_) {}),
                Expanded(
                  child: Text(
                    'I confirm that the transfer details are correct',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Icon(Icons.check_circle),
                label: Text(
                  _isProcessing ? 'Processing...' : 'Confirm Transfer',
                  style: const TextStyle(fontSize: 16),
                ),
                onPressed: _isProcessing
                    ? null
                    : () => _confirmTransfer(context),
              ),
            ),

            const SizedBox(height: 16),

            // Cancel Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('CANCEL'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    bool highlight = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
            color: highlight ? AppTheme.primaryColor : null,
          ),
        ),
      ],
    );
  }

  Future<void> _confirmTransfer(BuildContext context) async {
    setState(() => _isProcessing = true);
    try {
      final result = await ref
          .read(transactionsListProvider.notifier)
          .createTransaction(
            accountId: widget.fromAccount?.id ?? '',
            amount: widget.amount,
            transactionType: 'debit',
            category: 'transfer',
            description:
                widget.remark.isNotEmpty ? widget.remark : 'Transfer',
            toAccountId: widget.toAccountId,
          );
      if (!mounted) return;
      result.fold(
        (failure) {
          setState(() => _isProcessing = false);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        },
        (_) => _showSuccessDialog(context),
      );
    } catch (e) {
      setState(() => _isProcessing = false);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
      }
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: AppTheme.successColor,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              'Transfer Successful!',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '₹${widget.amount.toStringAsFixed(2)} has been transferred',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back
              Navigator.of(context).pop(); // Go back to transfer screen
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
