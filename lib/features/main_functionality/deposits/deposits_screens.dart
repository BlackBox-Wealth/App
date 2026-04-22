import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// FD Product Model
class FDProductModel {
  final String id;
  final String bankName;
  final String bankIcon;
  final double rate; // Annual interest rate
  final int minTenure; // In months
  final int maxTenure; // In months
  final double minAmount;
  final bool taxBenefit;
  final String? description;

  FDProductModel({
    required this.id,
    required this.bankName,
    required this.bankIcon,
    required this.rate,
    required this.minTenure,
    required this.maxTenure,
    required this.minAmount,
    required this.taxBenefit,
    this.description,
  });
}

// ==================== MOCK DATA ====================

class _MockDepositsData {
  static final fdProducts = [
    FDProductModel(
      id: '1',
      bankName: 'HDFC Bank',
      bankIcon: '🏦',
      rate: 6.75,
      minTenure: 7,
      maxTenure: 120,
      minAmount: 10000,
      taxBenefit: true,
      description: 'Industry-leading rates with tax-saving options',
    ),
    FDProductModel(
      id: '2',
      bankName: 'ICICI Bank',
      bankIcon: '🏦',
      rate: 6.50,
      minTenure: 6,
      maxTenure: 120,
      minAmount: 10000,
      taxBenefit: true,
      description: 'Flexible tenure and premature withdrawal options',
    ),
    FDProductModel(
      id: '3',
      bankName: 'SBI Bank',
      bankIcon: '🏦',
      rate: 6.40,
      minTenure: 7,
      maxTenure: 120,
      minAmount: 5000,
      taxBenefit: true,
      description: 'Highest security with government backing',
    ),
    FDProductModel(
      id: '4',
      bankName: 'Axis Bank',
      bankIcon: '🏦',
      rate: 6.65,
      minTenure: 7,
      maxTenure: 120,
      minAmount: 15000,
      taxBenefit: true,
      description: 'Competitive rates with digital convenience',
    ),
    FDProductModel(
      id: '5',
      bankName: 'Kotak Mahindra',
      bankIcon: '🏦',
      rate: 6.80,
      minTenure: 12,
      maxTenure: 120,
      minAmount: 25000,
      taxBenefit: true,
      description: 'Premium rates for larger investments',
    ),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// FD Calculator Widget
class FDCalculatorWidget extends StatefulWidget {
  final FDProductModel product;

  const FDCalculatorWidget({required this.product});

  @override
  State<FDCalculatorWidget> createState() => _FDCalculatorWidgetState();
}

class _FDCalculatorWidgetState extends State<FDCalculatorWidget> {
  late TextEditingController _principalController;
  late TextEditingController _tenureController;
  double _maturityAmount = 0;

  @override
  void initState() {
    super.initState();
    _principalController = TextEditingController(text: '100000');
    _tenureController = TextEditingController(text: '12');
    _calculateMaturity();
  }

  @override
  void dispose() {
    _principalController.dispose();
    _tenureController.dispose();
    super.dispose();
  }

  void _calculateMaturity() {
    final principal = double.tryParse(_principalController.text) ?? 0;
    final tenure = double.tryParse(_tenureController.text) ?? 0;

    if (principal > 0 && tenure > 0) {
      // Simple interest: A = P * (1 + r*t/100)
      final maturity =
          principal * (1 + (widget.product.rate * tenure / 100 / 12));
      setState(() => _maturityAmount = maturity);
    }
  }

  @override
  Widget build(BuildContext context) {
    final interest =
        _maturityAmount - (double.tryParse(_principalController.text) ?? 0);

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'FD Calculator',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing16),
          // Principal Input
          const Text(
            'Principal Amount',
            style: TextStyle(fontSize: 12, color: AppTheme.grey600),
          ),
          const SizedBox(height: UIConstants.spacing8),
          TextFormField(
            controller: _principalController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: '₹ ',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
              ),
            ),
            onChanged: (_) => _calculateMaturity(),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Slider(
            value: double.tryParse(_principalController.text) ?? 100000,
            min: widget.product.minAmount,
            max: 1000000,
            divisions: 199,
            label:
                '₹${(double.tryParse(_principalController.text) ?? 100000).toStringAsFixed(0)}',
            activeColor: AppTheme.primaryColor,
            onChanged: (value) {
              _principalController.text = value.toStringAsFixed(0);
              _calculateMaturity();
            },
          ),
          const SizedBox(height: UIConstants.spacing16),
          // Tenure Input
          const Text(
            'Tenure (Months)',
            style: TextStyle(fontSize: 12, color: AppTheme.grey600),
          ),
          const SizedBox(height: UIConstants.spacing8),
          TextFormField(
            controller: _tenureController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              suffixText: 'Months',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
              ),
            ),
            onChanged: (_) => _calculateMaturity(),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Slider(
            value: double.tryParse(_tenureController.text) ?? 12,
            min: widget.product.minTenure.toDouble(),
            max: widget.product.maxTenure.toDouble(),
            divisions: (widget.product.maxTenure - widget.product.minTenure),
            label:
                '${(double.tryParse(_tenureController.text) ?? 12).toStringAsFixed(0)} months',
            activeColor: AppTheme.primaryColor,
            onChanged: (value) {
              _tenureController.text = value.toStringAsFixed(0);
              _calculateMaturity();
            },
          ),
          const SizedBox(height: UIConstants.spacing16),
          // Results
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing12),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            ),
            child: Column(
              children: [
                _resultRow(
                  'Interest Earned',
                  '₹${interest.toStringAsFixed(0)}',
                  Colors.green,
                ),
                const SizedBox(height: UIConstants.spacing12),
                _resultRow(
                  'Maturity Amount',
                  '₹${_maturityAmount.toStringAsFixed(0)}',
                  AppTheme.primaryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _resultRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.grey600),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

// ==================== DEPOSITS LIST SCREEN ====================

class DepositsScreen extends ConsumerWidget {
  const DepositsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fdProducts = _MockDepositsData.fdProducts;

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Fixed Deposits'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Stats
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.1),
                    AppTheme.primaryColor.withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Grow your wealth with Fixed Deposits',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: UIConstants.spacing8),
                  const Text(
                    'Secure your future with guaranteed returns',
                    style: TextStyle(fontSize: 12, color: AppTheme.grey600),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (fdProducts.isNotEmpty) {
                          context.push('/open-fd', extra: fdProducts[0]);
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Open New FD'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // FD Products List
            Text(
              'Available FD Products',
              style:
                  Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ) ??
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing12),
            ...fdProducts.map(
              (product) => _buildFDProductCard(context, product),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFDProductCard(BuildContext context, FDProductModel product) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/open-fd', extra: product),
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          child: Padding(
            padding: const EdgeInsets.all(UIConstants.spacing16),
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
                          Row(
                            children: [
                              Text(
                                product.bankIcon,
                                style: const TextStyle(fontSize: 24),
                              ),
                              const SizedBox(width: UIConstants.spacing8),
                              Expanded(
                                child: Text(
                                  product.bankName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: UIConstants.spacing4),
                          if (product.description != null)
                            Text(
                              product.description!,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.grey600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${product.rate.toStringAsFixed(2)}%',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        const Text(
                          'p.a.',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing12),
                Row(
                  children: [
                    _buildBadge(
                      '${product.minTenure}M - ${product.maxTenure}M',
                      Icons.calendar_today_outlined,
                    ),
                    const SizedBox(width: UIConstants.spacing8),
                    _buildBadge(
                      'Min: ₹${(product.minAmount / 1000).toStringAsFixed(0)}K',
                      Icons.money_outlined,
                    ),
                    const SizedBox(width: UIConstants.spacing8),
                    if (product.taxBenefit)
                      _buildBadge('Tax Benefit', Icons.verified_outlined),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: AppTheme.grey400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacing8,
        vertical: UIConstants.spacing4,
      ),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.grey600),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppTheme.grey600),
          ),
        ],
      ),
    );
  }
}

// ==================== OPEN FD SCREEN ====================

class OpenFDScreen extends ConsumerWidget {
  final FDProductModel? product;

  const OpenFDScreen({this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayProduct = product ?? _MockDepositsData.fdProducts[0];

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Open FD'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Selected Bank Info
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Row(
                children: [
                  Text(
                    displayProduct.bankIcon,
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(width: UIConstants.spacing16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayProduct.bankName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: UIConstants.spacing4),
                        Text(
                          '${displayProduct.rate.toStringAsFixed(2)}% p.a.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // FD Calculator
            FDCalculatorWidget(product: displayProduct),
            const SizedBox(height: UIConstants.spacing24),

            // Key Features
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
                  const Text(
                    'Key Features',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  _buildFeatureRow('Safety', 'DICGC insured deposits'),
                  _buildFeatureRow('Flexibility', 'Partial withdrawal allowed'),
                  _buildFeatureRow(
                    'Tax Benefit',
                    displayProduct.taxBenefit
                        ? '5-year tax-saving FD available'
                        : 'Standard FD',
                  ),
                  _buildFeatureRow(
                    'Tenure',
                    '${displayProduct.minTenure}M - ${displayProduct.maxTenure}M',
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Terms and Conditions
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.05),
                borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
                border: Border.all(color: Colors.amber.withOpacity(0.2)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, size: 20, color: Colors.amber[800]),
                  const SizedBox(width: UIConstants.spacing12),
                  Expanded(
                    child: Text(
                      'By opening this FD, you agree to the bank\'s terms and conditions. Please read them carefully.',
                      style: TextStyle(fontSize: 11, color: Colors.amber[900]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Open FD Button
            SizedBox(
              width: double.infinity,
              height: UIConstants.buttonHeightLarge,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Opening FD with ${displayProduct.bankName}...',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    context.pop();
                  });
                },
                icon: const Icon(Icons.done_all),
                label: const Text('Open FD Now'),
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 18,
            color: AppTheme.primaryColor,
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
