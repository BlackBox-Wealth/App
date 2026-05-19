import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../providers/budgets_providers.dart';

// ─── Constants ────────────────────────────────────────────────────────────────

const _categories = [
  (value: 'food', label: 'Food & Dining', icon: '🍔'),
  (value: 'transport', label: 'Transport', icon: '🚗'),
  (value: 'entertainment', label: 'Entertainment', icon: '🎬'),
  (value: 'shopping', label: 'Shopping', icon: '🛒'),
  (value: 'utilities', label: 'Utilities', icon: '⚡'),
  (value: 'health', label: 'Health', icon: '🏥'),
  (value: 'education', label: 'Education', icon: '📚'),
  (value: 'rent', label: 'Rent', icon: '🏠'),
  (value: 'savings', label: 'Savings', icon: '💰'),
  (value: 'personal', label: 'Personal Care', icon: '💆'),
  (value: 'other', label: 'Other', icon: '📦'),
];

const _periods = [
  (value: 'monthly', label: 'Monthly'),
  (value: 'weekly', label: 'Weekly'),
  (value: 'yearly', label: 'Yearly'),
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class SetBudgetScreen extends ConsumerStatefulWidget {
  const SetBudgetScreen({super.key});

  @override
  ConsumerState<SetBudgetScreen> createState() => _SetBudgetScreenState();
}

class _SetBudgetScreenState extends ConsumerState<SetBudgetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();

  String _selectedCategory = 'food';
  String _selectedPeriod = 'monthly';
  bool _loading = false;

  double get _amount =>
      double.tryParse(_amountCtrl.text.replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      await ref.read(budgetsProvider.notifier).setBudget(
            category: _selectedCategory,
            amountLimit: _amount,
            period: _selectedPeriod,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Budget set successfully!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = _categories.firstWhere((c) => c.value == _selectedCategory);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Set Budget'),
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
              // ── Category ──
              _Label('Category'),
              const SizedBox(height: UIConstants.spacing8),
              _CategoryGrid(
                selected: _selectedCategory,
                onSelect: (v) => setState(() => _selectedCategory = v),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Amount Limit ──
              _Label('Amount Limit (₹)'),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _amountCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Amount is required';
                  final n = double.tryParse(v);
                  if (n == null) return 'Invalid amount';
                  if (n <= 0) return 'Must be greater than 0';
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'e.g. 10000',
                  filled: true,
                  fillColor: Colors.white,
                  prefixText: '₹  ',
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Period ──
              _Label('Period'),
              const SizedBox(height: UIConstants.spacing8),
              Row(
                children: _periods.map((p) {
                  final isSelected = _selectedPeriod == p.value;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedPeriod = p.value),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: EdgeInsets.only(
                          right: p != _periods.last
                              ? UIConstants.spacing8
                              : 0,
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: UIConstants.spacing12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(
                              UIConstants.radiusMedium),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primaryColor
                                : AppTheme.grey200,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          p.label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : AppTheme.grey700,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // ── Preview Card ──
              if (_amount > 0)
                _PreviewCard(
                  icon: selected.icon,
                  category: selected.label,
                  amount: _amount,
                  period: _selectedPeriod,
                ),
              if (_amount > 0) const SizedBox(height: UIConstants.spacing24),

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
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Set Budget'),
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

// ─── Category Grid ────────────────────────────────────────────────────────────

class _CategoryGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _CategoryGrid({required this.selected, required this.onSelect});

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
      itemCount: _categories.length,
      itemBuilder: (context, i) {
        final cat = _categories[i];
        final isSelected = selected == cat.value;
        return GestureDetector(
          onTap: () => onSelect(cat.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor : Colors.white,
              borderRadius:
                  BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(
                color: isSelected
                    ? AppTheme.primaryColor
                    : AppTheme.grey200,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cat.icon, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    cat.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppTheme.grey700,
                    ),
                    overflow: TextOverflow.ellipsis,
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
  final String icon;
  final String category;
  final double amount;
  final String period;

  const _PreviewCard({
    required this.icon,
    required this.category,
    required this.amount,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    final daily = switch (period) {
      'monthly' => amount / 30,
      'weekly' => amount / 7,
      'yearly' => amount / 365,
      _ => amount / 30,
    };

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.primaryUltraLight,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(
            color: AppTheme.primaryColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: UIConstants.spacing8),
              Text(
                'Budget Preview',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          const Divider(height: 1, color: AppTheme.primaryUltraLight),
          const SizedBox(height: UIConstants.spacing12),
          _PreviewRow(
            label: 'Category',
            value: category,
          ),
          _PreviewRow(
            label: 'Limit',
            value: _formatCurrency(amount),
          ),
          _PreviewRow(
            label: 'Period',
            value: _capitalize(period),
          ),
          _PreviewRow(
            label: 'Daily allowance',
            value: '≈ ${_formatCurrency(daily)}/day',
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _PreviewRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _PreviewRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: isLast ? 0 : UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppTheme.grey600)),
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

String _formatCurrency(double amount) {
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();
