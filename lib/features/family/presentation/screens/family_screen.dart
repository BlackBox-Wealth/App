import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../providers/family_providers.dart';

class FamilyScreen extends ConsumerWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final familyAsync = ref.watch(myFamilyProvider);
    final invitationsAsync = ref.watch(pendingInvitationsProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Family'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.person_add),
            tooltip: 'Invite Member',
            onPressed: () => _showInviteSheet(context, ref),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(myFamilyProvider);
          ref.invalidate(pendingInvitationsProvider);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // ── Pending Invitations ──────────────────────────────────────
            invitationsAsync.when(
              loading: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
              error: (e, s) => const SliverToBoxAdapter(child: SizedBox.shrink()),
              data: (data) {
                final invitations = data is List ? data : [];
                if (invitations.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                }
                return SliverToBoxAdapter(
                  child: _SectionHeader(
                    title: 'PENDING INVITATIONS',
                    badge: invitations.length,
                  ),
                );
              },
            ),
            invitationsAsync.when(
              loading: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
              error: (e, s) => const SliverToBoxAdapter(child: SizedBox.shrink()),
              data: (data) {
                final invitations = data is List ? data : [];
                if (invitations.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                }
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _InvitationCard(
                        invitation: invitations[i],
                        onAccept: () => _respondToInvitation(
                          context,
                          ref,
                          invitations[i],
                          'accept',
                        ),
                        onReject: () => _respondToInvitation(
                          context,
                          ref,
                          invitations[i],
                          'reject',
                        ),
                      ),
                      childCount: invitations.length,
                    ),
                  ),
                );
              },
            ),

            // ── Family Members ───────────────────────────────────────────
            const SliverToBoxAdapter(
              child: _SectionHeader(title: 'FAMILY MEMBERS'),
            ),
            familyAsync.when(
              loading: () => const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, s) => SliverFillRemaining(
                child: _ErrorState(
                  onRetry: () {
                    ref.invalidate(myFamilyProvider);
                    ref.invalidate(pendingInvitationsProvider);
                  },
                ),
              ),
              data: (data) {
                final members = _extractMembers(data);
                if (members.isEmpty) {
                  return const SliverFillRemaining(child: _EmptyState());
                }
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _MemberCard(
                        member: members[i],
                        onSetLimit: () =>
                            _showSetLimitSheet(context, members[i]),
                        onRemove: () =>
                            _showRemoveSheet(context, ref, members[i]),
                      ),
                      childCount: members.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showInviteSheet(context, ref),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(CupertinoIcons.person_add),
        label: const Text('Invite Member'),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  List<Map<String, dynamic>> _extractMembers(dynamic data) {
    if (data == null) return [];
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().toList();
    }
    if (data is Map<String, dynamic>) {
      final members = data['members'];
      if (members is List) {
        return members.whereType<Map<String, dynamic>>().toList();
      }
    }
    return [];
  }

  // ── Sheets & Dialogs ───────────────────────────────────────────────────────

  void _showInviteSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _InviteSheet(),
    );
  }

  void _showSetLimitSheet(
    BuildContext context,
    Map<String, dynamic> member,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _SetLimitSheet(member: member),
    );
  }

  Future<void> _respondToInvitation(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> invitation,
    String action,
  ) async {
    final id = invitation['invitation_id']?.toString() ??
        invitation['id']?.toString() ??
        '';
    if (id.isEmpty) return;

    final result = await ref
        .read(familyNotifierProvider.notifier)
        .respondToInvitation(invitationId: id, action: action);

    if (!context.mounted) return;
    result.fold(
      (f) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(f.message),
          backgroundColor: AppTheme.dangerColor,
        ),
      ),
      (_) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            action == 'accept'
                ? 'Invitation accepted!'
                : 'Invitation declined.',
          ),
        ),
      ),
    );
  }

  void _showRemoveSheet(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> member,
  ) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _RemoveMemberSheet(member: member, ref: ref),
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final int? badge;

  const _SectionHeader({required this.title, this.badge});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppTheme.grey500,
              letterSpacing: 1.2,
            ),
          ),
          if (badge != null && badge! > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.warningColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$badge',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Invitation Card ──────────────────────────────────────────────────────────

class _InvitationCard extends StatelessWidget {
  final Map<String, dynamic> invitation;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _InvitationCard({
    required this.invitation,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final email = invitation['inviter_email']?.toString() ??
        invitation['email']?.toString() ??
        'Unknown';

    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing8),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(color: AppTheme.warningColor.withValues(alpha: 0.3)),
        boxShadow: AppTheme.shadowXS,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.warningLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.person_fill,
              size: 20,
              color: AppTheme.warningColor,
            ),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Family Invitation',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  email,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey500,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _ActionButton(
                label: 'Accept',
                color: AppTheme.successColor,
                onTap: onAccept,
              ),
              const SizedBox(width: UIConstants.spacing8),
              _ActionButton(
                label: 'Decline',
                color: AppTheme.dangerColor,
                onTap: onReject,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

// ─── Member Card ──────────────────────────────────────────────────────────────

class _MemberCard extends StatelessWidget {
  final Map<String, dynamic> member;
  final VoidCallback onSetLimit;
  final VoidCallback onRemove;

  const _MemberCard({
    required this.member,
    required this.onSetLimit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final name = member['name']?.toString() ??
        member['full_name']?.toString() ??
        'Member';
    final email = member['email']?.toString() ?? '';
    final role = member['role']?.toString() ?? 'member';
    final isHead = role.toLowerCase() == 'head';
    final limit = member['spending_limit'];
    final limitStr = limit != null
        ? '₹${_formatAmount(double.tryParse(limit.toString()) ?? 0)}'
        : null;

    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(color: AppTheme.grey200),
        boxShadow: AppTheme.shadowXS,
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: UIConstants.spacing12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(width: 6),
                    if (isHead)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryUltraLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'HEAD',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryDark,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                  ],
                ),
                if (email.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    email,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.grey500,
                    ),
                  ),
                ],
                if (limitStr != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        CupertinoIcons.gauge,
                        size: 12,
                        color: AppTheme.grey400,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Limit: $limitStr',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.grey600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Actions menu
          if (!isHead)
            PopupMenuButton<String>(
              icon: const Icon(
                CupertinoIcons.ellipsis_vertical,
                size: 18,
                color: AppTheme.grey400,
              ),
              onSelected: (value) {
                if (value == 'limit') onSetLimit();
                if (value == 'remove') onRemove();
              },
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: 'limit',
                  child: Row(
                    children: [
                      Icon(CupertinoIcons.gauge, size: 16),
                      SizedBox(width: 8),
                      Text('Set Spending Limit'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'remove',
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.person_badge_minus,
                        size: 16,
                        color: AppTheme.dangerColor,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Remove Member',
                        style: TextStyle(color: AppTheme.dangerColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// ─── Invite Sheet ─────────────────────────────────────────────────────────────

enum _InviteState { idle, loading, success }

class _InviteSheet extends ConsumerStatefulWidget {
  const _InviteSheet();

  @override
  ConsumerState<_InviteSheet> createState() => _InviteSheetState();
}

class _InviteSheetState extends ConsumerState<_InviteSheet> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  _InviteState _state = _InviteState.idle;
  String? _serverError;
  String _sentTo = '';

  static final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]+$');

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: _state == _InviteState.success
            ? _buildSuccess(context)
            : _buildForm(context),
      ),
    );
  }

  // ── Success view ────────────────────────────────────────────────────────────

  Widget _buildSuccess(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 16),
        Container(
          width: 72,
          height: 72,
          decoration: const BoxDecoration(
            color: AppTheme.successLight,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            CupertinoIcons.checkmark_alt,
            size: 36,
            color: AppTheme.successColor,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Invitation Sent!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We sent a family invitation to',
          style: const TextStyle(fontSize: 13, color: AppTheme.grey500),
        ),
        const SizedBox(height: 4),
        Text(
          _sentTo,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'They will appear in your family once they accept.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: AppTheme.grey500),
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _state = _InviteState.idle;
                    _emailController.clear();
                    _serverError = null;
                  });
                },
                child: const Text('Invite Another'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Form view ───────────────────────────────────────────────────────────────

  Widget _buildForm(BuildContext context) {
    final isLoading = _state == _InviteState.loading;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.grey300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Icon + title
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryUltraLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  CupertinoIcons.person_add,
                  size: 22,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Invite Family Member',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.grey900,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Send an invitation by email',
                    style: TextStyle(fontSize: 12, color: AppTheme.grey500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Email field
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => isLoading ? null : _submit(),
            onChanged: (_) {
              if (_serverError != null) setState(() => _serverError = null);
            },
            validator: (v) {
              final val = v?.trim() ?? '';
              if (val.isEmpty) return 'Email is required';
              if (!_emailRegex.hasMatch(val)) return 'Enter a valid email address';
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Email Address',
              hintText: 'e.g. spouse@example.com',
              prefixIcon: const Icon(CupertinoIcons.mail),
              errorText: _serverError,
              suffixIcon: _emailController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(CupertinoIcons.clear_circled_solid,
                          size: 18, color: AppTheme.grey400),
                      onPressed: () {
                        _emailController.clear();
                        setState(() => _serverError = null);
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 8),

          // Helper text
          const Text(
            'They will receive an email to join your family account.',
            style: TextStyle(fontSize: 11, color: AppTheme.grey500),
          ),
          const SizedBox(height: 24),

          // Submit button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isLoading ? null : _submit,
              icon: isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(CupertinoIcons.paperplane_fill, size: 16),
              label: Text(isLoading ? 'Sending…' : 'Send Invitation'),
            ),
          ),
        ],
      ),
    );
  }

  // ── Submit ──────────────────────────────────────────────────────────────────

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    setState(() {
      _state = _InviteState.loading;
      _serverError = null;
    });

    final result =
        await ref.read(familyNotifierProvider.notifier).inviteMember(email);

    if (!mounted) return;

    result.fold(
      (failure) => setState(() {
        _state = _InviteState.idle;
        _serverError = failure.message;
      }),
      (_) => setState(() {
        _sentTo = email;
        _state = _InviteState.success;
      }),
    );
  }
}

// ─── Set Limit Sheet ──────────────────────────────────────────────────────────

class _SetLimitSheet extends ConsumerStatefulWidget {
  final Map<String, dynamic> member;

  const _SetLimitSheet({required this.member});

  @override
  ConsumerState<_SetLimitSheet> createState() => _SetLimitSheetState();
}

class _SetLimitSheetState extends ConsumerState<_SetLimitSheet> {
  final _formKey = GlobalKey<FormState>();
  final _limitController = TextEditingController();
  bool _loading = false;
  String? _serverError;

  static const _presets = [5000.0, 10000.0, 25000.0, 50000.0];

  @override
  void initState() {
    super.initState();
    // Pre-fill existing limit if set
    final existing = widget.member['spending_limit'];
    if (existing != null) {
      final val = double.tryParse(existing.toString());
      if (val != null && val > 0) {
        _limitController.text = val.toStringAsFixed(0);
      }
    }
  }

  @override
  void dispose() {
    _limitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.member['name']?.toString() ??
        widget.member['full_name']?.toString() ??
        'Member';
    final isLoading = _loading;

    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.grey300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Header
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.infoLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    CupertinoIcons.gauge,
                    size: 22,
                    color: AppTheme.infoColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Set Spending Limit',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Monthly limit for $name',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Amount field
            TextFormField(
              controller: _limitController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => isLoading ? null : _submit(),
              onChanged: (_) {
                if (_serverError != null) setState(() => _serverError = null);
              },
              validator: (v) {
                final val = double.tryParse(v?.trim() ?? '');
                if (val == null) return 'Enter a valid amount';
                if (val <= 0) return 'Amount must be greater than zero';
                if (val > 10000000) return 'Amount exceeds maximum limit';
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Monthly Limit',
                prefixText: '₹ ',
                hintText: '0',
                errorText: _serverError,
                suffixIcon: _limitController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          CupertinoIcons.clear_circled_solid,
                          size: 18,
                          color: AppTheme.grey400,
                        ),
                        onPressed: () {
                          _limitController.clear();
                          setState(() => _serverError = null);
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 16),

            // Preset chips
            Wrap(
              spacing: 8,
              children: _presets.map((amount) {
                final label = _formatPreset(amount);
                final current = double.tryParse(_limitController.text.trim());
                final isSelected = current == amount;
                return ChoiceChip(
                  label: Text(label),
                  selected: isSelected,
                  onSelected: (_) {
                    _limitController.text = amount.toStringAsFixed(0);
                    setState(() => _serverError = null);
                  },
                  selectedColor: AppTheme.primaryColor,
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppTheme.grey700,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            const Text(
              'Head-only: only the family head can set or change limits.',
              style: TextStyle(fontSize: 11, color: AppTheme.grey500),
            ),
            const SizedBox(height: 24),

            // Submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : _submit,
                icon: isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(CupertinoIcons.checkmark_alt, size: 16),
                label: Text(isLoading ? 'Saving…' : 'Set Limit'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final amount = double.parse(_limitController.text.trim());
    final memberId = widget.member['user_id']?.toString() ??
        widget.member['id']?.toString() ??
        '';
    if (memberId.isEmpty) return;

    setState(() {
      _loading = true;
      _serverError = null;
    });

    final result = await ref
        .read(familyNotifierProvider.notifier)
        .setSpendingLimit(memberUserId: memberId, spendingLimit: amount);

    if (!mounted) return;

    result.fold(
      (f) => setState(() {
        _loading = false;
        _serverError = f.message;
      }),
      (_) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Spending limit set to ₹${_formatPreset(amount)} for ${
                widget.member['name']?.toString() ??
                widget.member['full_name']?.toString() ??
                'member'
              }.'
            ),
          ),
        );
      },
    );
  }
}

String _formatPreset(double amount) {
  if (amount >= 10000000) return '${(amount / 10000000).toStringAsFixed(1)}Cr';
  if (amount >= 100000) return '${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(0)}K';
  return amount.toStringAsFixed(0);
}

// ─── Remove Member Sheet ──────────────────────────────────────────────────────

class _RemoveMemberSheet extends ConsumerStatefulWidget {
  final Map<String, dynamic> member;
  final WidgetRef ref;

  const _RemoveMemberSheet({required this.member, required this.ref});

  @override
  ConsumerState<_RemoveMemberSheet> createState() => _RemoveMemberSheetState();
}

class _RemoveMemberSheetState extends ConsumerState<_RemoveMemberSheet> {
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final name = widget.member['name']?.toString() ??
        widget.member['full_name']?.toString() ??
        'this member';
    final email = widget.member['email']?.toString() ?? '';
    final limit = widget.member['spending_limit'];
    final limitStr = limit != null
        ? '₹${_formatPreset(double.tryParse(limit.toString()) ?? 0)}'
        : null;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.grey300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          // Danger icon
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppTheme.dangerLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.person_badge_minus,
              size: 30,
              color: AppTheme.dangerColor,
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            'Remove Family Member',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Are you sure you want to remove $name from your family?',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: AppTheme.grey500),
          ),
          const SizedBox(height: 20),

          // Member summary card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: AppTheme.grey50,
              borderRadius: BorderRadius.circular(UIConstants.radiusXL),
              border: Border.all(color: AppTheme.grey200),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: UIConstants.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.grey900,
                        ),
                      ),
                      if (email.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          email,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey500,
                          ),
                        ),
                      ],
                      if (limitStr != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.gauge,
                              size: 11,
                              color: AppTheme.grey400,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Limit: $limitStr / month',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.grey600,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Warning note
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing12,
              vertical: UIConstants.spacing8,
            ),
            decoration: BoxDecoration(
              color: AppTheme.warningLight,
              borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
            ),
            child: Row(
              children: [
                const Icon(
                  CupertinoIcons.exclamationmark_triangle,
                  size: 14,
                  color: AppTheme.warningColor,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'This will revoke their access to shared family finances.',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.warningColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Inline server error
          if (_error != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing12,
                vertical: UIConstants.spacing8,
              ),
              decoration: BoxDecoration(
                color: AppTheme.dangerLight,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
              ),
              child: Row(
                children: [
                  const Icon(
                    CupertinoIcons.xmark_circle,
                    size: 14,
                    color: AppTheme.dangerColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _error!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.dangerColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _loading ? null : () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.dangerColor,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        AppTheme.dangerColor.withValues(alpha: 0.5),
                  ),
                  onPressed: _loading ? null : _remove,
                  icon: _loading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(
                          CupertinoIcons.person_badge_minus,
                          size: 16,
                        ),
                  label: Text(_loading ? 'Removing…' : 'Remove'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _remove() async {
    final id = widget.member['user_id']?.toString() ??
        widget.member['id']?.toString() ??
        '';
    if (id.isEmpty) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    final result = await ref
        .read(familyNotifierProvider.notifier)
        .removeMember(id);

    if (!mounted) return;

    result.fold(
      (f) => setState(() {
        _loading = false;
        _error = f.message;
      }),
      (_) {
        final name = widget.member['name']?.toString() ??
            widget.member['full_name']?.toString() ??
            'Member';
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$name has been removed from your family.'),
            backgroundColor: AppTheme.dangerColor,
          ),
        );
      },
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppTheme.primaryUltraLight,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('👨‍👩‍👧‍👦', style: TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
            const Text(
              'No family members yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            const Text(
              'Invite family members to manage\nshared finances together.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppTheme.grey500),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Error State ──────────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppTheme.grey400),
          const SizedBox(height: UIConstants.spacing16),
          const Text(
            'Failed to load family data',
            style: TextStyle(color: AppTheme.grey600),
          ),
          const SizedBox(height: UIConstants.spacing12),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

String _formatAmount(double amount) {
  if (amount >= 10000000) return '${(amount / 10000000).toStringAsFixed(1)}Cr';
  if (amount >= 100000) return '${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(1)}K';
  return amount.toStringAsFixed(0);
}
