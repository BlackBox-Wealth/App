import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Beneficiary Model
class BeneficiaryModel {
  final String id;
  final String name;
  final String accountNumber;
  final String bankName;
  final String ifscCode;
  final bool isFavorite;
  final String? accountIcon;
  final DateTime addedDate;

  BeneficiaryModel({
    required this.id,
    required this.name,
    required this.accountNumber,
    required this.bankName,
    required this.ifscCode,
    required this.isFavorite,
    this.accountIcon,
    required this.addedDate,
  });
}

// ==================== MOCK DATA ====================

class _MockTransfersData {
  static final beneficiaries = [
    BeneficiaryModel(
      id: '1',
      name: 'Rahul Sharma',
      accountNumber: '1234****5678',
      bankName: 'HDFC Bank',
      ifscCode: 'HDFC0001234',
      isFavorite: true,
      accountIcon: '👤',
      addedDate: DateTime(2023, 1, 15),
    ),
    BeneficiaryModel(
      id: '2',
      name: 'Priya Singh',
      accountNumber: '8765****4321',
      bankName: 'ICICI Bank',
      ifscCode: 'ICIC0004567',
      isFavorite: true,
      accountIcon: '👤',
      addedDate: DateTime(2023, 3, 20),
    ),
    BeneficiaryModel(
      id: '3',
      name: 'Amit Patel',
      accountNumber: '5432****1098',
      bankName: 'Axis Bank',
      ifscCode: 'AXIS0007890',
      isFavorite: false,
      accountIcon: '👤',
      addedDate: DateTime(2023, 6, 10),
    ),
    BeneficiaryModel(
      id: '4',
      name: 'Neha Gupta',
      accountNumber: '2109****8765',
      bankName: 'SBI Bank',
      ifscCode: 'SBIN0009876',
      isFavorite: false,
      accountIcon: '👤',
      addedDate: DateTime(2023, 9, 25),
    ),
  ];

  static const transferLimits = {
    'perTransaction': 100000.0,
    'perDay': 500000.0,
    'perMonth': 2000000.0,
  };

  static const riskWarnings = [
    {
      'title': 'Verify Beneficiary Details',
      'description':
          'Double-check account number and IFSC code before confirming',
      'icon': '⚠️',
    },
    {
      'title': 'No Refund Policy',
      'description':
          'Once transferred, amount cannot be recovered if details are incorrect',
      'icon': '⚡',
    },
    {
      'title': 'Instant Transfer',
      'description': 'Amount will be deducted immediately from your account',
      'icon': '⏱️',
    },
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Beneficiary Card
class BeneficiaryCard extends StatelessWidget {
  final BeneficiaryModel beneficiary;
  final VoidCallback onSelect;
  final VoidCallback? onFavoriteChange;

  const BeneficiaryCard({
    required this.beneficiary,
    required this.onSelect,
    this.onFavoriteChange,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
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
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              ),
              child: Center(
                child: Text(beneficiary.accountIcon ?? '👤',
                    style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: UIConstants.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    beneficiary.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing2),
                  Text(
                    '${beneficiary.bankName} • ${beneficiary.accountNumber}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.grey600,
                        ),
                  ),
                ],
              ),
            ),
            if (onFavoriteChange != null)
              GestureDetector(
                onTap: onFavoriteChange,
                child: Icon(
                  beneficiary.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: beneficiary.isFavorite ? Colors.red : AppTheme.grey400,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Risk Warning Card
class RiskWarningCard extends StatelessWidget {
  final String title;
  final String description;
  final String icon;

  const RiskWarningCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing12),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.05),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: Colors.orange.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.grey600,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== BENEFICIARY LIST SCREEN ====================

/// Beneficiary List Screen
class BeneficiaryListScreen extends ConsumerStatefulWidget {
  final bool isSelectionMode;

  const BeneficiaryListScreen({
    this.isSelectionMode = false,
  });

  @override
  ConsumerState<BeneficiaryListScreen> createState() =>
      _BeneficiaryListScreenState();
}

class _BeneficiaryListScreenState extends ConsumerState<BeneficiaryListScreen> {
  late List<BeneficiaryModel> _beneficiaries;
  late String _selectedSort;

  @override
  void initState() {
    super.initState();
    _beneficiaries = _MockTransfersData.beneficiaries;
    _selectedSort = 'favorites';
    _applySort();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Beneficiaries'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_outlined),
            onPressed: _navigateToAddBeneficiary,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sort Options
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing12,
                vertical: UIConstants.spacing8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: DropdownButton<String>(
                value: _selectedSort,
                isExpanded: true,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(
                    value: 'favorites',
                    child: Text('Favorites First'),
                  ),
                  DropdownMenuItem(
                    value: 'recent',
                    child: Text('Recently Added'),
                  ),
                  DropdownMenuItem(
                    value: 'name',
                    child: Text('A to Z'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedSort = value;
                      _applySort();
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
            ..._beneficiaries.map(
              (beneficiary) => BeneficiaryCard(
                beneficiary: beneficiary,
                onSelect: () => _selectBeneficiary(beneficiary),
                onFavoriteChange: widget.isSelectionMode
                    ? null
                    : () => _toggleFavorite(beneficiary),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
          ],
        ),
      ),
    );
  }

  void _applySort() {
    switch (_selectedSort) {
      case 'recent':
        _beneficiaries.sort((a, b) => b.addedDate.compareTo(a.addedDate));
        break;
      case 'name':
        _beneficiaries.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'favorites':
      default:
        _beneficiaries.sort((a, b) {
          if (a.isFavorite == b.isFavorite) {
            return a.name.compareTo(b.name);
          }
          return b.isFavorite ? 1 : -1;
        });
    }
  }

  void _selectBeneficiary(BeneficiaryModel beneficiary) {
    if (widget.isSelectionMode) {
      context.pop(beneficiary);
    }
  }

  void _toggleFavorite(BeneficiaryModel beneficiary) {
    setState(() {
      final index = _beneficiaries.indexWhere((b) => b.id == beneficiary.id);
      if (index != -1) {
        _beneficiaries[index] = BeneficiaryModel(
          id: beneficiary.id,
          name: beneficiary.name,
          accountNumber: beneficiary.accountNumber,
          bankName: beneficiary.bankName,
          ifscCode: beneficiary.ifscCode,
          isFavorite: !beneficiary.isFavorite,
          accountIcon: beneficiary.accountIcon,
          addedDate: beneficiary.addedDate,
        );
      }
    });
  }

  void _navigateToAddBeneficiary() {
    context.push('/add-beneficiary');
  }
}

// ==================== ADD BENEFICIARY SCREEN ====================

/// Add Beneficiary Screen
class AddBeneficiaryScreen extends ConsumerStatefulWidget {
  const AddBeneficiaryScreen();

  @override
  ConsumerState<AddBeneficiaryScreen> createState() =>
      _AddBeneficiaryScreenState();
}

class _AddBeneficiaryScreenState extends ConsumerState<AddBeneficiaryScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _accountNumberController;
  late TextEditingController _ifscController;
  late TextEditingController _bankNameController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _accountNumberController = TextEditingController();
    _ifscController = TextEditingController();
    _bankNameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _accountNumberController.dispose();
    _ifscController.dispose();
    _bankNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Add Beneficiary'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info Card
              Container(
                padding: const EdgeInsets.all(UIConstants.spacing12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info, color: Colors.blue, size: 20),
                    const SizedBox(width: UIConstants.spacing12),
                    Expanded(
                      child: Text(
                        'Please verify all details carefully',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Colors.blue[700],
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // Beneficiary Name
              Text(
                'Beneficiary Name',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'Enter full name',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: UIConstants.spacing20),

              // Bank Name
              Text(
                'Bank Name',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _bankNameController,
                decoration: InputDecoration(
                  hintText: 'e.g., HDFC Bank',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Bank name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: UIConstants.spacing20),

              // Account Number
              Text(
                'Account Number',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _accountNumberController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter account number',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Account number is required';
                  }
                  if (value!.length < 10) {
                    return 'Invalid account number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: UIConstants.spacing20),

              // IFSC Code
              Text(
                'IFSC Code',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _ifscController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  hintText: 'e.g., HDFC0001234',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'IFSC code is required';
                  }
                  if (value!.length != 11) {
                    return 'IFSC code must be 11 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: UIConstants.spacing32),

              // Add Button
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: ElevatedButton(
                  onPressed: _isProcessing ? null : _handleAddBeneficiary,
                  child: _isProcessing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Add Beneficiary'),
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleAddBeneficiary() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Beneficiary added successfully')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== TRANSFER SCREEN ====================

/// Transfer Screen - Main transfer flow
class TransferScreen extends ConsumerStatefulWidget {
  const TransferScreen();

  @override
  ConsumerState<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends ConsumerState<TransferScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController _amountController;
  late TextEditingController _remarksController;
  BeneficiaryModel? _selectedBeneficiary;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _remarksController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Transfer Money'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Transfer Limits Card
              Container(
                padding: const EdgeInsets.all(UIConstants.spacing12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                  border:
                      Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transfer Limits',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: UIConstants.spacing8),
                    _buildLimitRow(
                      'Per Transaction',
                      '₹${(_MockTransfersData.transferLimits['perTransaction'] ?? 0).toStringAsFixed(0)}',
                    ),
                    const SizedBox(height: UIConstants.spacing4),
                    _buildLimitRow(
                      'Per Day',
                      '₹${(_MockTransfersData.transferLimits['perDay'] ?? 0).toStringAsFixed(0)}',
                    ),
                    const SizedBox(height: UIConstants.spacing4),
                    _buildLimitRow(
                      'Per Month',
                      '₹${(_MockTransfersData.transferLimits['perMonth'] ?? 0).toStringAsFixed(0)}',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // Select Beneficiary
              Text(
                'Select Beneficiary',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              GestureDetector(
                onTap: _selectBeneficiary,
                child: Container(
                  padding: const EdgeInsets.all(UIConstants.spacing12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    border: Border.all(color: AppTheme.grey200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selectedBeneficiary?.name ?? 'Select beneficiary',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: _selectedBeneficiary == null
                                          ? AppTheme.grey600
                                          : Colors.black,
                                    ),
                          ),
                          if (_selectedBeneficiary != null)
                            Text(
                              _selectedBeneficiary!.accountNumber,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: AppTheme.grey600),
                            ),
                        ],
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),

              // Amount
              Text(
                'Amount',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter amount',
                  prefixText: '₹ ',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Amount is required';
                  }
                  final amount = double.tryParse(value!);
                  if (amount == null || amount <= 0) {
                    return 'Invalid amount';
                  }
                  if (amount > 100000) {
                    return 'Amount exceeds transaction limit';
                  }
                  return null;
                },
              ),
              const SizedBox(height: UIConstants.spacing20),

              // Remarks
              Text(
                'Remarks (Optional)',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              TextFormField(
                controller: _remarksController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Add a note for this transfer',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusMedium),
                    borderSide: const BorderSide(color: AppTheme.grey200),
                  ),
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: ElevatedButton(
                  onPressed:
                      _selectedBeneficiary == null ? null : _handleContinue,
                  child: const Text('Continue'),
                ),
              ),
              const SizedBox(height: UIConstants.spacing20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLimitRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  Future<void> _selectBeneficiary() async {
    final result = await context.push(
      '/beneficiaries?selectionMode=true',
    ) as BeneficiaryModel?;

    if (result != null) {
      setState(() => _selectedBeneficiary = result);
    }
  }

  void _handleContinue() {
    if (!_formKey.currentState!.validate() || _selectedBeneficiary == null) {
      return;
    }

    context.push('/transfer-confirmation', extra: {
      'beneficiary': _selectedBeneficiary,
      'amount': double.parse(_amountController.text),
      'remarks': _remarksController.text,
    });
  }
}

// ==================== TRANSFER CONFIRMATION SCREEN ====================

/// Transfer Confirmation Screen with risk warnings
class TransferConfirmationScreen extends ConsumerStatefulWidget {
  final BeneficiaryModel? beneficiary;
  final double? amount;
  final String? remarks;

  const TransferConfirmationScreen({
    this.beneficiary,
    this.amount,
    this.remarks,
  });

  @override
  ConsumerState<TransferConfirmationScreen> createState() =>
      _TransferConfirmationScreenState();
}

class _TransferConfirmationScreenState
    extends ConsumerState<TransferConfirmationScreen> {
  late BeneficiaryModel _beneficiary;
  late double _amount;

  bool _acceptedRisks = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _beneficiary = widget.beneficiary ?? _MockTransfersData.beneficiaries[0];
    _amount = widget.amount ?? 1000.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Confirm Transfer'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount Card
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Amount to Transfer',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.grey600,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing8),
                  Text(
                    '₹${_amount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),

            // Beneficiary Details
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Transferring To',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(UIConstants.radiusMedium),
                        ),
                        child: Center(
                          child: Text(_beneficiary.accountIcon ?? '👤',
                              style: const TextStyle(fontSize: 24)),
                        ),
                      ),
                      const SizedBox(width: UIConstants.spacing12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _beneficiary.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: UIConstants.spacing2),
                            Text(
                              _beneficiary.accountNumber,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: AppTheme.grey600),
                            ),
                            const SizedBox(height: UIConstants.spacing2),
                            Text(
                              _beneficiary.bankName,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: AppTheme.grey600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),

            // Risk Warnings
            Text(
              'Important Warnings',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: UIConstants.spacing12),
            ..._MockTransfersData.riskWarnings
                .map(
                  (warning) => RiskWarningCard(
                    title: warning['title'] as String,
                    description: warning['description'] as String,
                    icon: warning['icon'] as String,
                  ),
                )
                .toList(),
            const SizedBox(height: UIConstants.spacing20),

            // Acceptance Checkbox
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: _acceptedRisks,
                    onChanged: (value) {
                      setState(() => _acceptedRisks = value ?? false);
                    },
                  ),
                  Expanded(
                    child: Text(
                      'I have verified the details and accept all risks',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              height: UIConstants.buttonHeightLarge,
              child: ElevatedButton(
                onPressed: _acceptedRisks && !_isProcessing
                    ? _handleConfirmTransfer
                    : null,
                child: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Confirm Transfer'),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
          ],
        ),
      ),
    );
  }

  Future<void> _handleConfirmTransfer() async {
    setState(() => _isProcessing = true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 3));

      if (mounted) {
        // Navigate to success screen
        context.push('/transfer-success', extra: {
          'beneficiaryName': _beneficiary.name,
          'amount': _amount,
          'refNo': 'TXN${DateTime.now().millisecondsSinceEpoch}',
        });
      }
    } catch (e) {
      if (mounted) {
        context.push('/transfer-failure', extra: {
          'reason': e.toString(),
          'beneficiaryName': _beneficiary.name,
        });
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== TRANSFER SUCCESS SCREEN ====================

/// Transfer Success Screen
class TransferSuccessScreen extends ConsumerWidget {
  final String? beneficiaryName;
  final double? amount;
  final String? refNo;

  const TransferSuccessScreen({
    this.beneficiaryName,
    this.amount,
    this.refNo,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bName = beneficiaryName ?? 'Beneficiary';
    final amt = amount ?? 0.0;
    final ref_no = refNo ?? 'REF0000000000';

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(UIConstants.spacing24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success Icon
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 60,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // Success Message
              Text(
                'Transfer Successful!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              Text(
                '₹${amt.toStringAsFixed(2)} has been transferred',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.grey600,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing32),

              // Details Card
              Container(
                padding: const EdgeInsets.all(UIConstants.spacing16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                  border: Border.all(color: AppTheme.grey200),
                ),
                child: Column(
                  children: [
                    _buildSuccessRow('Beneficiary', bName),
                    const SizedBox(height: UIConstants.spacing12),
                    const Divider(),
                    const SizedBox(height: UIConstants.spacing12),
                    _buildSuccessRow('Amount', '₹${amt.toStringAsFixed(2)}'),
                    const SizedBox(height: UIConstants.spacing12),
                    const Divider(),
                    const SizedBox(height: UIConstants.spacing12),
                    _buildSuccessRow('Reference No', ref_no),
                  ],
                ),
              ),
              const SizedBox(height: UIConstants.spacing32),

              // Buttons
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: ElevatedButton(
                  onPressed: () => context.go('/dashboard'),
                  child: const Text('Back to Home'),
                ),
              ),
              const SizedBox(height: UIConstants.spacing12),
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: OutlinedButton(
                  onPressed: () => context.go('/transactions'),
                  child: const Text('View Transactions'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// ==================== TRANSFER FAILURE SCREEN ====================

/// Transfer Failure Screen
class TransferFailureScreen extends ConsumerWidget {
  final String? reason;
  final String? beneficiaryName;

  const TransferFailureScreen({
    this.reason,
    this.beneficiaryName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(UIConstants.spacing24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Failure Icon
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.cancel,
                  size: 60,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: UIConstants.spacing24),

              // Failure Message
              Text(
                'Transfer Failed',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              Text(
                reason ?? 'An error occurred during the transfer',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.grey600,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: UIConstants.spacing32),

              // Buttons
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: ElevatedButton(
                  onPressed: () => context.go('/transfer'),
                  child: const Text('Try Again'),
                ),
              ),
              const SizedBox(height: UIConstants.spacing12),
              SizedBox(
                width: double.infinity,
                height: UIConstants.buttonHeightLarge,
                child: OutlinedButton(
                  onPressed: () => context.go('/dashboard'),
                  child: const Text('Back to Home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
