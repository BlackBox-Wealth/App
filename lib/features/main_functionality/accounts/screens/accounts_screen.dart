import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import 'package:WealthVault/features/main_functionality/transactions/presentation/providers/transactions_provider.dart';
import 'package:WealthVault/features/main_functionality/transactions/screens/transactions_screen.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/widgets/common_widgets.dart';
import 'package:WealthVault/core/utils/animation_utils.dart';

class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen({super.key});

  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen>
    with SingleTickerProviderStateMixin {
  String _selectedFilter = 'All';
  String _searchQuery = '';
  bool _searchExpanded = false;
  late AnimationController _searchAnimController;
  late Animation<double> _searchHeightAnim;
  final FocusNode _searchFocusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  final List<String> _searchSuggestions = [
    'HDFC Savings Account',
    'SBI Current Account',
    'ICICI Fixed Deposit',
    'Axis Investment Account',
    'Kotak Savings Account',
  ];

  @override
  void initState() {
    super.initState();
    _searchAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _searchHeightAnim = Tween<double>(begin: 50.0, end: 300.0).animate(
      CurvedAnimation(parent: _searchAnimController, curve: Curves.easeOut),
    );
    _searchFocusNode.addListener(() {
      if (_searchFocusNode.hasFocus && !_searchExpanded) {
        setState(() => _searchExpanded = true);
        _searchAnimController.forward();
      }
    });
  }

  void _collapseSearch() {
    setState(() {
      _searchExpanded = false;
      _searchQuery = '';
      _searchController.clear();
    });
    _searchAnimController.reverse();
    _searchFocusNode.unfocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchAnimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsListProvider);
    final AsyncValue<dynamic> netWorthAsync = const AsyncValue.data(null);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: accountsAsync.when(
        loading: () =>
            const LoadingWidget(message: 'Gathering your accounts...'),
        error: (err, stack) => ErrorMessageWidget(
          message: 'Failed to sync accounts. Please check your connection.',
          onRetry: () => ref.refresh(accountsListProvider),
        ),
        data: (accounts) {
          final filteredAccounts = accounts.where((acc) {
            final matchesFilter =
                _selectedFilter == 'All' ||
                (acc.accountType?.toString().toLowerCase() ==
                    _selectedFilter.toLowerCase());
            final matchesSearch =
                acc.bankName?.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ??
                true;
            return matchesFilter && matchesSearch;
          }).toList();

          return _buildBody(context, ref, filteredAccounts, netWorthAsync);
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    List<dynamic> accounts,
    AsyncValue<dynamic> netWorthAsync,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(accountsListProvider);
      },
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: netWorthAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (netWorth) => _NetWorthHero(
                netWorth: netWorth,
                accountCount: accounts.length,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildQuickActions(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          _buildFiltersAndSearch(),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          if (accounts.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: EmptyStateWidget(
                  title: _searchQuery.isNotEmpty
                      ? 'No matches'
                      : 'No accounts found',
                  subtitle: _searchQuery.isNotEmpty
                      ? 'Try adjusting your search or filters'
                      : 'Connect your first bank account to track your wealth.',
                  icon: _searchQuery.isNotEmpty
                      ? CupertinoIcons.search
                      : CupertinoIcons.creditcard,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _AccountCard(
                      account: accounts[index],
                      index: index,
                      onTap: () => _navigateToDetails(context, accounts[index]),
                    ),
                  ),
                  childCount: accounts.length,
                ),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'icon': CupertinoIcons.paperplane,
        'label': 'Transfer',
        'color': AppTheme.primaryColor,
      },
      {
        'icon': CupertinoIcons.doc_text,
        'label': 'Bills',
        'color': const Color(0xFFF59E0B),
      },
      {
        'icon': CupertinoIcons.arrow_2_squarepath,
        'label': 'Exchange',
        'color': const Color(0xFF10B981),
      },
      {
        'icon': CupertinoIcons.qrcode_viewfinder,
        'label': 'Scan',
        'color': const Color(0xFF6366F1),
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions
          .map(
            (action) => _QuickActionItem(
              icon: action['icon'] as IconData,
              label: action['label'] as String,
              color: action['color'] as Color,
            ),
          )
          .toList(),
    );
  }

  Widget _buildFiltersAndSearch() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AnimatedBuilder(
              animation: _searchAnimController,
              builder: (context, _) => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.grey100),
                  boxShadow: _searchExpanded
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .08),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      focusNode: _searchFocusNode,
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      style: const TextStyle(color: AppTheme.grey900),

                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        prefixIcon: const Icon(
                          CupertinoIcons.search,
                          size: 18,
                          color: AppTheme.grey400,
                        ),
                        suffixIcon: _searchExpanded
                            ? IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: AppTheme.grey400,
                                ),
                                onPressed: _collapseSearch,
                              )
                            : null,
                        hintText: 'Search bank or account type...',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey400,
                        ),
                        border: InputBorder.none,
                        fillColor: Colors.transparent,
                      ),
                    ),
                    if (_searchExpanded)
                      SizedBox(
                        height: _searchHeightAnim.value - 50,
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          itemCount: _searchSuggestions.length,
                          itemBuilder: (context, index) => ListTile(
                            dense: true,
                            leading: const Icon(
                              Icons.history,
                              size: 16,
                              color: AppTheme.grey400,
                            ),
                            title: Text(
                              _searchSuggestions[index],
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.grey600,
                              ),
                            ),
                            onTap: () {
                              setState(() {
                                _searchQuery = _searchSuggestions[index];
                                _searchController.text =
                                    _searchSuggestions[index];
                              });
                              _collapseSearch();
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Savings', 'Current', 'Deposits', 'Investment']
                  .map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _FilterChip(
                        label: f,
                        isSelected: _selectedFilter == f,
                        onTap: () => setState(() => _selectedFilter = f),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDetails(BuildContext context, dynamic account) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (_) => AccountDetailsScreen(account: account),
      ),
    );
  }

  void _showAddAccountDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddAccountBottomSheet(),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _QuickActionItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedInteractiveButton(
      onPressed: () {},
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey700,
            ),
          ),
        ],
      ),
    );
  }
}

class _NetWorthHero extends StatelessWidget {
  final dynamic netWorth;
  final int accountCount;

  const _NetWorthHero({required this.netWorth, required this.accountCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL NET WORTH',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.5),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    // Icon(
                    //   CupertinoIcons.eye_slash,
                    //   color: Colors.white70,
                    //   size: 12,
                    // ),
                    // SizedBox(width: 4),
                    // Text(
                    //   'Hide',
                    //   style: TextStyle(color: Colors.white70, fontSize: 10),
                    // ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '₹${(netWorth?.netWorth ?? 0).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")}',
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _HeroStat(label: 'Accounts', value: '$accountCount'),
              const Spacer(),
              _HeroStat(
                label: 'Gain (Mo)',
                value: '+₹24,500',
                color: Colors.greenAccent,
              ),
              const Spacer(),
              _HeroStat(
                label: 'Avg Rate',
                value: '4.2%',
                color: Colors.blueAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  const _HeroStat({required this.label, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 9,
            color: Colors.white.withOpacity(0.4),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: color ?? Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _AccountCard extends StatelessWidget {
  final dynamic account;
  final int index;
  final VoidCallback onTap;

  const _AccountCard({
    required this.account,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSaving = (account.accountType ?? '')
        .toString()
        .toLowerCase()
        .contains('saving');

    return AnimatedInteractiveButton(
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isSaving
                        ? AppTheme.primaryColor.withOpacity(0.1)
                        : AppTheme.grey100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    isSaving
                        ? CupertinoIcons.briefcase_fill
                        : CupertinoIcons.creditcard_fill,
                    color: isSaving ? AppTheme.primaryColor : AppTheme.grey700,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.bankName ?? 'Bank Account',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '•••• ${(account.accountNumber ?? '0000').toString().substring((account.accountNumber ?? '0000').toString().length - 4)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.successColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    (account.accountType ?? 'Savings').toString().toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.successColor,
                    ),
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Divider(height: 1, color: AppTheme.grey50),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AVAILABLE BALANCE',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.grey400,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${(account.balance).toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.grey800,
                      ),
                    ),
                  ],
                ),
                const Icon(
                  CupertinoIcons.chevron_right,
                  size: 18,
                  color: AppTheme.grey300,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.grey100,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : AppTheme.grey600,
          ),
        ),
      ),
    );
  }
}

class _AddAccountBottomSheet extends StatelessWidget {
  const _AddAccountBottomSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Link New Account',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Connect your financial world. We use bank-grade security to sync your data.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.grey500, height: 1.4),
          ),
          const SizedBox(height: 32),
          _buildLinkOption(
            CupertinoIcons.bolt_fill,
            'Automatic Sync',
            'Connect via Plaid or Salt Edge',
            AppTheme.primaryColor,
          ),
          const SizedBox(height: 16),
          _buildLinkOption(
            CupertinoIcons.pencil_ellipsis_rectangle,
            'Manual Entry',
            'Add balance and details manually',
            AppTheme.grey700,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'CONTINUE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildLinkOption(
    IconData icon,
    String title,
    String sub,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grey50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.grey100),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(fontSize: 12, color: AppTheme.grey500),
                ),
              ],
            ),
          ),
          const Icon(
            CupertinoIcons.chevron_right,
            size: 16,
            color: AppTheme.grey400,
          ),
        ],
      ),
    );
  }
}

// ─── Account Details Screen ───────────────────────────────────────────────────

class AccountDetailsScreen extends ConsumerWidget {
  final dynamic account;
  const AccountDetailsScreen({super.key, required this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(transactionsListProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            elevation: 0,
            backgroundColor: AppTheme.primaryColor,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: _buildDetailHero(),
              title: Text(
                account.bankName ?? 'Account',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(CupertinoIcons.ellipsis_vertical),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: _buildActionGrid(),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'RECENT TRANSACTIONS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.grey500,
                      letterSpacing: 0.5,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (_) => TransactionsScreen(
                          accountId: account.id,
                        ),
                      ),
                    ),
                    child: const Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          transactionsAsync.when(
            loading: () => const SliverFillRemaining(
              child: Center(child: CupertinoActivityIndicator()),
            ),
            error: (e, _) =>
                SliverFillRemaining(child: Center(child: Text('Error: $e'))),
            data: (txns) => SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _TransactionTile(txn: txns[index]),
                  childCount: txns.length,
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  Widget _buildDetailHero() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0052A3), Color(0xFF1A7FE0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Available Balance',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '₹${(account.balance).toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildMiniInfo(
                'TYPE',
                (account.accountType ?? 'Savings').toString().toUpperCase(),
              ),
              const SizedBox(width: 40),
              _buildMiniInfo(
                'ACCOUNT NO',
                '•••• ${(account.accountNumber ?? '0000').toString().substring((account.accountNumber ?? '0000').toString().length - 4)}',
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildMiniInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 9,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildActionGrid() {
    final actions = [
      {
        'icon': CupertinoIcons.paperplane_fill,
        'label': 'Transfer',
        'color': Colors.blue,
      },
      {
        'icon': CupertinoIcons.doc_text_fill,
        'label': 'Statement',
        'color': Colors.orange,
      },
      {
        'icon': CupertinoIcons.creditcard_fill,
        'label': 'Cards',
        'color': Colors.purple,
      },
      {
        'icon': CupertinoIcons.settings,
        'label': 'Settings',
        'color': Colors.grey,
      },
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 16,
      children: actions
          .map(
            (a) => Column(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: (a['color'] as Color).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    a['icon'] as IconData,
                    color: a['color'] as Color,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  a['label'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey700,
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final dynamic txn;
  const _TransactionTile({required this.txn});

  @override
  Widget build(BuildContext context) {
    final isIncome = (txn.amount ?? 0) > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.grey100),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.grey50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                txn.category == 'Income' ? '💰' : '💳',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  txn.description ?? 'Transaction',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  txn.createdAt.toString().substring(0, 10),
                  style: const TextStyle(fontSize: 11, color: AppTheme.grey500),
                ),
              ],
            ),
          ),
          Text(
            '${isIncome ? '+' : ''}₹${(txn.amount ?? 0).abs().toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: isIncome ? AppTheme.successColor : AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }
}
