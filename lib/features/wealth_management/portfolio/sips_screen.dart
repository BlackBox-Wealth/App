import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/features/wealth_management/portfolio/domain/entities/sip.dart';
import 'package:WealthVault/features/wealth_management/portfolio/presentation/providers/investments_providers.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';

// ==================== SIP LIST SCREEN ====================

class SipsScreen extends ConsumerWidget {
  const SipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sipsAsync = ref.watch(sipsProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('SIPs'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showCreateSipSheet(context, ref),
          ),
        ],
      ),
      body: sipsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Failed to load SIPs',
                style: TextStyle(color: AppTheme.grey600)),
            const SizedBox(height: UIConstants.spacing12),
            ElevatedButton(
                onPressed: () => ref.read(sipsProvider.notifier).refresh(),
                child: const Text('Retry')),
          ]),
        ),
        data: (sips) {
          if (sips.isEmpty) {
            return Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('No SIPs yet',
                    style: TextStyle(color: AppTheme.grey600)),
                const SizedBox(height: UIConstants.spacing12),
                ElevatedButton(
                    onPressed: () => _showCreateSipSheet(context, ref),
                    child: const Text('Start a SIP')),
              ]),
            );
          }

          final totalInvested =
              sips.fold<double>(0, (s, sip) => s + sip.totalInvested);
          final totalValue =
              sips.fold<double>(0, (s, sip) => s + sip.currentValue);

          return RefreshIndicator(
            onRefresh: () => ref.read(sipsProvider.notifier).refresh(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(UIConstants.spacing16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Summary card
                    Container(
                      padding: const EdgeInsets.all(UIConstants.spacing16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          AppTheme.primaryColor.withValues(alpha: 0.8),
                          AppTheme.primaryColor.withValues(alpha: 0.4),
                        ]),
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusMedium),
                      ),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _summaryItem('Total Invested',
                                '₹${(totalInvested / 1000).toStringAsFixed(0)}K'),
                            _summaryItem('Current Value',
                                '₹${(totalValue / 1000).toStringAsFixed(0)}K'),
                            _summaryItem('Active SIPs',
                                '${sips.where((s) => s.status == 'active').length}'),
                          ]),
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    ...sips.map((sip) => _SipCard(
                          sip: sip,
                          onEdit: () => _showEditSipSheet(context, ref, sip),
                        )),
                  ]),
            ),
          );
        },
      ),
    );
  }

  Widget _summaryItem(String label, String value) => Column(children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: UIConstants.spacing4),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ]);

  void _showCreateSipSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _CreateSipSheet(ref: ref),
    );
  }

  void _showEditSipSheet(BuildContext context, WidgetRef ref, Sip sip) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _EditSipSheet(ref: ref, sip: sip),
    );
  }
}

// ==================== SIP CARD ====================

class _SipCard extends StatelessWidget {
  final Sip sip;
  final VoidCallback onEdit;

  const _SipCard({required this.sip, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final isGain = sip.profitLoss >= 0;
    final statusColor =
        sip.status == 'active' ? Colors.green : AppTheme.grey500;

    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(sip.name,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: UIConstants.spacing2),
              Text(sip.fundName,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.grey600)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing8,
                vertical: UIConstants.spacing4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            ),
            child: Text(sip.status.toUpperCase(),
                style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: statusColor)),
          ),
          const SizedBox(width: UIConstants.spacing8),
          IconButton(
              icon: const Icon(Icons.edit_outlined,
                  size: 18, color: AppTheme.grey500),
              onPressed: onEdit,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints()),
        ]),
        const SizedBox(height: UIConstants.spacing12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _infoItem('Amount', '₹${sip.amount.toStringAsFixed(0)}'),
          _infoItem('Frequency', sip.frequency),
          _infoItem('Installments', '${sip.installmentsCount}'),
          _infoItem(
              'P&L',
              '${isGain ? '+' : ''}${sip.profitLossPct.toStringAsFixed(1)}%',
              color: isGain ? Colors.green : Colors.red),
        ]),
        if (sip.nextInstallment != null) ...[
          const SizedBox(height: UIConstants.spacing8),
          Text('Next: ${sip.nextInstallment}',
              style: const TextStyle(fontSize: 10, color: AppTheme.grey500)),
        ],
      ]),
    );
  }

  Widget _infoItem(String label, String value, {Color? color}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: const TextStyle(fontSize: 9, color: AppTheme.grey500)),
        const SizedBox(height: UIConstants.spacing2),
        Text(value,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color ?? AppTheme.grey900)),
      ]);
}

// ==================== CREATE SIP SHEET ====================

class _CreateSipSheet extends ConsumerStatefulWidget {
  final WidgetRef ref;
  const _CreateSipSheet({required this.ref});

  @override
  ConsumerState<_CreateSipSheet> createState() => _CreateSipSheetState();
}

class _CreateSipSheetState extends ConsumerState<_CreateSipSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _fundNameCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _startDateCtrl = TextEditingController();
  String _fundCategory = 'equity';
  String _frequency = 'monthly';
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _fundNameCtrl.dispose();
    _amountCtrl.dispose();
    _startDateCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final accountsAsync = widget.ref.read(accountsListProvider);
    final accounts = accountsAsync.maybeWhen(
        data: (a) => a, orElse: () => []);
    if (accounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No accounts available')));
      return;
    }

    setState(() => _loading = true);
    final result = await ref.read(sipsProvider.notifier).createSip(
          name: _nameCtrl.text.trim(),
          fundName: _fundNameCtrl.text.trim(),
          fundCategory: _fundCategory,
          amount: double.parse(_amountCtrl.text),
          frequency: _frequency,
          startDate: _startDateCtrl.text.trim(),
          accountId: accounts.first.id,
        );
    setState(() => _loading = false);

    if (!mounted) return;
    result.fold(
      (f) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(f.message))),
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('SIP created successfully!')));
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: UIConstants.spacing16,
          right: UIConstants.spacing16,
          top: UIConstants.spacing24),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Start a SIP',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: UIConstants.spacing16),
                _field('SIP Name', 'e.g., Wealth Builder', _nameCtrl,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Required' : null),
                const SizedBox(height: UIConstants.spacing12),
                _field('Fund Name', 'e.g., HDFC Top 100', _fundNameCtrl,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Required' : null),
                const SizedBox(height: UIConstants.spacing12),
                _dropdown('Fund Category', _fundCategory,
                    ['equity', 'debt', 'hybrid', 'index'],
                    (v) => setState(() => _fundCategory = v!)),
                const SizedBox(height: UIConstants.spacing12),
                _field('Monthly Amount (₹)', '1000', _amountCtrl,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Required';
                      if (double.tryParse(v) == null) return 'Invalid';
                      return null;
                    }),
                const SizedBox(height: UIConstants.spacing12),
                _dropdown('Frequency', _frequency,
                    ['daily', 'weekly', 'monthly', 'quarterly'],
                    (v) => setState(() => _frequency = v!)),
                const SizedBox(height: UIConstants.spacing12),
                _field('Start Date', 'YYYY-MM-DD', _startDateCtrl,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Required' : null),
                const SizedBox(height: UIConstants.spacing24),
                SizedBox(
                  width: double.infinity,
                  height: UIConstants.buttonHeightLarge,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Create SIP'),
                  ),
                ),
                const SizedBox(height: UIConstants.spacing24),
              ]),
        ),
      ),
    );
  }

  Widget _field(String label, String hint, TextEditingController ctrl,
      {TextInputType keyboardType = TextInputType.text,
      String? Function(String?)? validator}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
      const SizedBox(height: UIConstants.spacing4),
      TextFormField(
        controller: ctrl,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium)),
          contentPadding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing12,
              vertical: UIConstants.spacing12),
          isDense: true,
        ),
      ),
    ]);
  }

  Widget _dropdown(String label, String value, List<String> options,
      void Function(String?) onChanged) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
      const SizedBox(height: UIConstants.spacing4),
      DropdownButtonFormField<String>(
        value: value,
        items: options
            .map((o) => DropdownMenuItem(value: o, child: Text(o)))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium)),
          contentPadding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing12,
              vertical: UIConstants.spacing12),
          isDense: true,
        ),
      ),
    ]);
  }
}

// ==================== EDIT SIP SHEET ====================

class _EditSipSheet extends ConsumerStatefulWidget {
  final WidgetRef ref;
  final Sip sip;
  const _EditSipSheet({required this.ref, required this.sip});

  @override
  ConsumerState<_EditSipSheet> createState() => _EditSipSheetState();
}

class _EditSipSheetState extends ConsumerState<_EditSipSheet> {
  late final TextEditingController _amountCtrl;
  late String _frequency;
  late String _status;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _amountCtrl =
        TextEditingController(text: widget.sip.amount.toStringAsFixed(0));
    _frequency = widget.sip.frequency;
    _status = widget.sip.status;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _loading = true);
    final result = await ref.read(sipsProvider.notifier).updateSip(
          widget.sip.id,
          amount: double.tryParse(_amountCtrl.text),
          frequency: _frequency,
          status: _status,
        );
    setState(() => _loading = false);

    if (!mounted) return;
    result.fold(
      (f) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(f.message))),
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('SIP updated successfully!')));
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: UIConstants.spacing16,
          right: UIConstants.spacing16,
          top: UIConstants.spacing24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Edit SIP: ${widget.sip.name}',
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: UIConstants.spacing16),
        TextField(
          controller: _amountCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Amount (₹)',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium)),
            isDense: true,
          ),
        ),
        const SizedBox(height: UIConstants.spacing12),
        DropdownButtonFormField<String>(
          value: _frequency,
          items: ['daily', 'weekly', 'monthly', 'quarterly']
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) => setState(() => _frequency = v!),
          decoration: InputDecoration(
            labelText: 'Frequency',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium)),
            isDense: true,
          ),
        ),
        const SizedBox(height: UIConstants.spacing12),
        DropdownButtonFormField<String>(
          value: _status,
          items: ['active', 'paused', 'cancelled']
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) => setState(() => _status = v!),
          decoration: InputDecoration(
            labelText: 'Status',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium)),
            isDense: true,
          ),
        ),
        const SizedBox(height: UIConstants.spacing24),
        SizedBox(
          width: double.infinity,
          height: UIConstants.buttonHeightLarge,
          child: ElevatedButton(
            onPressed: _loading ? null : _submit,
            child: _loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Update SIP'),
          ),
        ),
        const SizedBox(height: UIConstants.spacing24),
      ]),
    );
  }
}
