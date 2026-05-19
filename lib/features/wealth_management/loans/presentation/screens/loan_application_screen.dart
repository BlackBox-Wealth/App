import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../providers/loans_providers.dart';

// ─── Constants ────────────────────────────────────────────────────────────────

const _loanTypes = [
  (value: 'personal', label: 'Personal', icon: '👤'),
  (value: 'home', label: 'Home', icon: '🏠'),
  (value: 'car', label: 'Car', icon: '🚗'),
  (value: 'education', label: 'Education', icon: '🎓'),
  (value: 'business', label: 'Business', icon: '💼'),
  (value: 'gold', label: 'Gold', icon: '🥇'),
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class LoanApplicationScreen extends ConsumerStatefulWidget {
  const LoanApplicationScreen({super.key});

  @override
  ConsumerState<LoanApplicationScreen> createState() => _LoanApplicationScreenState();
}

class _LoanApplicationScreenState extends ConsumerState<LoanApplicationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _purposeCtrl = TextEditingController();

  String _selectedType = 'personal';
  int _tenureMonths = 12;
  bool _loading = false;

  double get _amount => double.tryParse(_amountCtrl.text.replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _purposeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      final result = await ref.read(loansProvider.notifier).applyLoan(
            loanType: _selectedType,
            amount: _amount,
            tenureMonths: _tenureMonths,
            purpose: _purposeCtrl.text.trim(),
          );

      if (!mounted) return;

      result.fold(
        (failure) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.toString())),
        ),
        (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Loan application submitted!')),
          );
          context.pop();
        },
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Apply for Loan'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(UIConstants.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Loan Type ──
              _Label('Loan Type'),
              const SizedBox(height: UIConstants.spacing8),
              _LoanTypeGrid(
                selected: _selectedType,
                onSelect: (v) => setState(() => _selectedType = v),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Amount ──
              _Label('Loan Amount (₹)'),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Amount is required';
                  final n = double.tryParse(v);
                  if (n == null) return 'Invalid amount';
                  if (n <= 0) return 'Must be greater than 0';
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'e.g. 500000',
                  filled: true,
                  fillColor: Colors.white,
                  prefixText: '₹  ',
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Tenure ──
              _Label('Tenure: $_tenureMonths months'),
              const SizedBox(height: UIConstants.spacing4),
              Slider(
                value: _tenureMonths.toDouble(),
                min: 6,
                max: 360,
                divisions: 59,
                activeColor: AppTheme.primaryColor,
                label: '$_tenureMonths months',
                onChanged: (v) => setState(() => _tenureMonths = v.round()),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: UIConstants.spacing8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('6 mo', style: TextStyle(fontSize: 11, color: AppTheme.grey500)),
                    Text('360 mo', style: TextStyle(fontSize: 11, color: AppTheme.grey500)),
                  ],
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Purpose ──
              _Label('Purpose'),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _purposeCtrl,
                maxLines: 2,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Purpose is required';
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Briefly describe the purpose of this loan',
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // ── Preview ──
              if (_amount > 0) ...[
                _PreviewCard(
                  loanType: _selectedType,
                  amount: _amount,
                  tenureMonths: _tenureMonths,
                ),
                const SizedBox(height: UIConstants.spacing24),
              ],

              // ── Submit ──
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: ElevatedButton(
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Submit Application'),
                ),
              ),
              const SizedBox(height: UIConstants.spacing16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Loan Type Grid ───────────────────────────────────────────────────────────

class _LoanTypeGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;
  const _LoanTypeGrid({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: UIConstants.spacing8,
        crossAxisSpacing: UIConstants.spacing8,
        childAspectRatio: 2.4,
      ),
      itemCount: _loanTypes.length,
      itemBuilder: (context, i) {
        final type = _loanTypes[i];
        final isSelected = selected == type.value;
        return GestureDetector(
          onTap: () => onSelect(type.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor : Colors.white,
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(
                color: isSelected ? AppTheme.primaryColor : AppTheme.grey200,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(type.icon, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 5),
                Text(
                  type.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppTheme.grey700,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Preview Card ─────────────────────────────────────────────────────────────

class _PreviewCard extends StatelessWidget {
  final String loanType;
  final double amount;
  final int tenureMonths;
  const _PreviewCard({required this.loanType, required this.amount, required this.tenureMonths});

  @override
  Widget build(BuildContext context) {
    final emi = _calcEmi(amount, tenureMonths);
    final type = _loanTypes.firstWhere((t) => t.value == loanType);

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.primaryUltraLight,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(type.icon, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: UIConstants.spacing8),
              const Text(
                'Loan Preview',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          _Row('Loan Type', type.label),
          _Row('Amount', _formatCurrency(amount)),
          _Row('Tenure', '$tenureMonths months'),
          _Row('Est. EMI', '≈ ${_formatCurrency(emi)}/month', isLast: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;
  const _Row(this.label, this.value, {this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared ───────────────────────────────────────────────────────────────────

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.grey700,
        ),
      );
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

/// Simple flat-rate EMI estimate (no interest rate from API yet)
double _calcEmi(double amount, int months) => months > 0 ? amount / months : 0;

String _formatCurrency(double amount) {
  if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(2)}Cr';
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
  return '₹${amount.toStringAsFixed(0)}';
}
