import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../providers/assets_providers.dart';

// ─── Asset Types ──────────────────────────────────────────────────────────────

const _assetTypes = [
  (value: 'property', label: 'Property', icon: '🏠'),
  (value: 'gold', label: 'Gold', icon: '🪙'),
  (value: 'vehicle', label: 'Vehicle', icon: '🚗'),
  (value: 'stocks', label: 'Stocks', icon: '📈'),
  (value: 'mutual_fund', label: 'Mutual Fund', icon: '📊'),
  (value: 'fd', label: 'Fixed Deposit', icon: '🏦'),
  (value: 'crypto', label: 'Crypto', icon: '₿'),
  (value: 'art', label: 'Art / Collectibles', icon: '🎨'),
  (value: 'other', label: 'Other', icon: '💼'),
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class AddAssetScreen extends ConsumerStatefulWidget {
  const AddAssetScreen({super.key});

  @override
  ConsumerState<AddAssetScreen> createState() => _AddAssetScreenState();
}

class _AddAssetScreenState extends ConsumerState<AddAssetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _purchasePriceCtrl = TextEditingController();
  final _currentValuationCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();

  String _selectedType = 'property';
  String _purchaseDate = '';
  bool _loading = false;

  // Live appreciation preview
  double get _purchasePrice =>
      double.tryParse(_purchasePriceCtrl.text.replaceAll(',', '')) ?? 0;
  double get _currentValuation =>
      double.tryParse(_currentValuationCtrl.text.replaceAll(',', '')) ?? 0;
  double get _appreciation => _currentValuation - _purchasePrice;
  double get _appreciationPct =>
      _purchasePrice > 0 ? (_appreciation / _purchasePrice) * 100 : 0;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _purchasePriceCtrl.dispose();
    _currentValuationCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1980),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context)
              .colorScheme
              .copyWith(primary: AppTheme.primaryColor),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _purchaseDate =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_purchaseDate.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a purchase date')),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      await ref.read(assetsProvider.notifier).addAsset(
            name: _nameCtrl.text.trim(),
            assetType: _selectedType,
            purchasePrice: _purchasePrice,
            currentValuation: _currentValuation,
            purchaseDate: _purchaseDate,
            description: _descriptionCtrl.text.trim().isEmpty
                ? null
                : _descriptionCtrl.text.trim(),
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Asset added successfully!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Add Asset'),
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
              // ── Asset Type Selector ──
              _SectionLabel(label: 'Asset Type'),
              const SizedBox(height: UIConstants.spacing8),
              _AssetTypeGrid(
                selected: _selectedType,
                onSelect: (v) => setState(() => _selectedType = v),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // ── Asset Name ──
              _SectionLabel(label: 'Asset Name'),
              const SizedBox(height: UIConstants.spacing8),
              _FormField(
                controller: _nameCtrl,
                hint: 'e.g., 2BHK Apartment, Gold Coins',
                onChanged: (_) => setState(() {}),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: UIConstants.spacing16),

              // ── Purchase Price & Current Valuation ──
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionLabel(label: 'Purchase Price (₹)'),
                        const SizedBox(height: UIConstants.spacing8),
                        _FormField(
                          controller: _purchasePriceCtrl,
                          hint: '0',
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.]'))
                          ],
                          onChanged: (_) => setState(() {}),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Required';
                            if (double.tryParse(v) == null) return 'Invalid';
                            if (double.parse(v) <= 0) return 'Must be > 0';
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: UIConstants.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionLabel(label: 'Current Value (₹)'),
                        const SizedBox(height: UIConstants.spacing8),
                        _FormField(
                          controller: _currentValuationCtrl,
                          hint: '0',
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.]'))
                          ],
                          onChanged: (_) => setState(() {}),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Required';
                            if (double.tryParse(v) == null) return 'Invalid';
                            if (double.parse(v) <= 0) return 'Must be > 0';
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: UIConstants.spacing12),

              // ── Live Appreciation Preview ──
              if (_purchasePrice > 0 && _currentValuation > 0)
                _AppreciationPreview(
                  appreciation: _appreciation,
                  appreciationPct: _appreciationPct,
                ),
              if (_purchasePrice > 0 && _currentValuation > 0)
                const SizedBox(height: UIConstants.spacing16),

              // ── Purchase Date ──
              _SectionLabel(label: 'Purchase Date'),
              const SizedBox(height: UIConstants.spacing8),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing16,
                    vertical: UIConstants.spacing16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    border: Border.all(color: AppTheme.grey300, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 18,
                        color: _purchaseDate.isEmpty
                            ? AppTheme.grey400
                            : AppTheme.primaryColor,
                      ),
                      const SizedBox(width: UIConstants.spacing12),
                      Text(
                        _purchaseDate.isEmpty
                            ? 'Select purchase date'
                            : _purchaseDate,
                        style: TextStyle(
                          fontSize: 14,
                          color: _purchaseDate.isEmpty
                              ? AppTheme.grey500
                              : AppTheme.grey900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: UIConstants.spacing16),

              // ── Description ──
              _SectionLabel(label: 'Description (optional)'),
              const SizedBox(height: UIConstants.spacing8),
              _FormField(
                controller: _descriptionCtrl,
                hint: 'e.g., 2BHK in Koramangala, purchased for investment',
                maxLines: 3,
              ),
              const SizedBox(height: UIConstants.spacing32),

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
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Add Asset'),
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

// ─── Asset Type Grid ──────────────────────────────────────────────────────────

class _AssetTypeGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _AssetTypeGrid({required this.selected, required this.onSelect});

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
      itemCount: _assetTypes.length,
      itemBuilder: (context, i) {
        final type = _assetTypes[i];
        final isSelected = selected == type.value;
        return GestureDetector(
          onTap: () => onSelect(type.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor : Colors.white,
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(
                color:
                    isSelected ? AppTheme.primaryColor : AppTheme.grey200,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(type.icon, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    type.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppTheme.grey700,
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

// ─── Appreciation Preview ─────────────────────────────────────────────────────

class _AppreciationPreview extends StatelessWidget {
  final double appreciation;
  final double appreciationPct;

  const _AppreciationPreview({
    required this.appreciation,
    required this.appreciationPct,
  });

  @override
  Widget build(BuildContext context) {
    final isGain = appreciation >= 0;
    final color = isGain ? AppTheme.successColor : AppTheme.dangerColor;
    final bg = isGain ? AppTheme.successLight : AppTheme.dangerLight;
    final sign = isGain ? '+' : '';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacing16,
        vertical: UIConstants.spacing12,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isGain ? Icons.trending_up : Icons.trending_down,
            color: color,
            size: 20,
          ),
          const SizedBox(width: UIConstants.spacing8),
          Text(
            'Appreciation: ',
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '$sign${_formatCurrency(appreciation)}  ($sign${appreciationPct.toStringAsFixed(1)}%)',
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppTheme.grey700,
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final int maxLines;

  const _FormField({
    required this.controller,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

String _formatCurrency(double amount) {
  final abs = amount.abs();
  if (abs >= 10000000) return '₹${(abs / 10000000).toStringAsFixed(2)}Cr';
  if (abs >= 100000) return '₹${(abs / 100000).toStringAsFixed(2)}L';
  if (abs >= 1000) return '₹${(abs / 1000).toStringAsFixed(1)}K';
  return '₹${abs.toStringAsFixed(0)}';
}
