import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/features/wealth_management/portfolio/domain/entities/investment_goal.dart';
import 'package:WealthVault/features/wealth_management/portfolio/presentation/providers/investments_providers.dart';

// ==================== GOALS LIST SCREEN ====================

class GoalsListScreen extends ConsumerWidget {
  const GoalsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(investmentGoalsProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Financial Goals'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/goals/create'),
          ),
        ],
      ),
      body: goalsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Failed to load goals',
                style: TextStyle(color: AppTheme.grey600)),
            const SizedBox(height: UIConstants.spacing12),
            ElevatedButton(
                onPressed: () =>
                    ref.read(investmentGoalsProvider.notifier).refresh(),
                child: const Text('Retry')),
          ]),
        ),
        data: (goals) {
          final active = goals.where((g) => g.currentAmount < g.targetAmount).length;
          final completed =
              goals.where((g) => g.currentAmount >= g.targetAmount).length;

          return RefreshIndicator(
            onRefresh: () =>
                ref.read(investmentGoalsProvider.notifier).refresh(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(UIConstants.spacing16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats row
                    Container(
                      padding: const EdgeInsets.all(UIConstants.spacing16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusMedium),
                        border: Border.all(color: AppTheme.grey200),
                      ),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _statItem('Total', '${goals.length}', '🎯'),
                            _statItem('Active', '$active', '⏳'),
                            _statItem('Completed', '$completed', '✅'),
                          ]),
                    ),
                    const SizedBox(height: UIConstants.spacing24),

                    if (goals.isEmpty)
                      Center(
                        child: Column(children: [
                          const SizedBox(height: UIConstants.spacing24),
                          const Text('No goals yet',
                              style: TextStyle(color: AppTheme.grey600)),
                          const SizedBox(height: UIConstants.spacing12),
                          ElevatedButton(
                              onPressed: () => context.push('/goals/create'),
                              child: const Text('Create your first goal')),
                        ]),
                      )
                    else
                      ...goals.map((goal) => _GoalCard(
                            goal: goal,
                            onTap: () => context.push(
                                '/goals/${goal.id}',
                                extra: goal),
                            onDelete: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('Delete Goal'),
                                  content: Text(
                                      'Delete "${goal.name}"?'),
                                  actions: [
                                    TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text('Cancel')),
                                    TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text('Delete',
                                            style: TextStyle(
                                                color: Colors.red))),
                                  ],
                                ),
                              );
                              if (confirm == true && context.mounted) {
                                await ref
                                    .read(investmentGoalsProvider.notifier)
                                    .deleteGoal(goal.id);
                              }
                            },
                          )),
                  ]),
            ),
          );
        },
      ),
    );
  }

  Widget _statItem(String label, String value, String icon) {
    return Column(children: [
      Text(icon, style: const TextStyle(fontSize: 24)),
      const SizedBox(height: UIConstants.spacing4),
      Text(value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: UIConstants.spacing4),
      Text(label,
          style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
    ]);
  }
}

// ==================== GOAL CARD ====================

class _GoalCard extends StatelessWidget {
  final InvestmentGoal goal;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _GoalCard(
      {required this.goal, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final progress =
        (goal.currentAmount / goal.targetAmount).clamp(0.0, 1.0);
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              child: Text(goal.name,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            IconButton(
                icon: const Icon(Icons.delete_outline,
                    size: 18, color: AppTheme.grey500),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints()),
          ]),
          const SizedBox(height: UIConstants.spacing4),
          Text('Deadline: ${goal.deadline}',
              style:
                  const TextStyle(fontSize: 10, color: AppTheme.grey500)),
          const SizedBox(height: UIConstants.spacing12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(
                '₹${(goal.currentAmount / 100000).toStringAsFixed(1)}L / ₹${(goal.targetAmount / 100000).toStringAsFixed(1)}L',
                style:
                    const TextStyle(fontSize: 11, color: AppTheme.grey600)),
            Text('${(progress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor)),
          ]),
          const SizedBox(height: UIConstants.spacing8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: AppTheme.grey200,
              valueColor: AlwaysStoppedAnimation<Color>(
                  progress >= 1.0 ? Colors.green : AppTheme.primaryColor),
            ),
          ),
        ]),
      ),
    );
  }
}

// ==================== GOAL DETAILS SCREEN ====================

class GoalDetailsScreen extends ConsumerWidget {
  final String goalId;
  final InvestmentGoal? goal;

  const GoalDetailsScreen({super.key, required this.goalId, this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(investmentGoalsProvider);

    final displayGoal = goal ??
        goalsAsync.maybeWhen(
          data: (goals) {
            try {
              return goals.firstWhere((g) => g.id == goalId);
            } catch (_) {
              return null;
            }
          },
          orElse: () => null,
        );

    if (displayGoal == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Goal Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final progress =
        (displayGoal.currentAmount / displayGoal.targetAmount).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Goal Details'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Delete Goal'),
                  content: Text('Delete "${displayGoal.name}"?'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancel')),
                    TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Delete',
                            style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirm == true && context.mounted) {
                await ref
                    .read(investmentGoalsProvider.notifier)
                    .deleteGoal(displayGoal.id);
                if (context.mounted) context.pop();
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(displayGoal.name,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900)),
            const SizedBox(height: UIConstants.spacing4),
            Text('Deadline: ${displayGoal.deadline}',
                style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
          ])),
          const SizedBox(height: UIConstants.spacing16),

          // Progress
          _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Progress',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900)),
            const SizedBox(height: UIConstants.spacing16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Saved',
                    style: TextStyle(fontSize: 11, color: AppTheme.grey600)),
                Text(
                    '₹${(displayGoal.currentAmount / 100000).toStringAsFixed(1)}L',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor)),
              ]),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [
                    AppTheme.primaryColor.withValues(alpha: 0.8),
                    AppTheme.primaryColor.withValues(alpha: 0.3),
                  ]),
                ),
                child: Center(
                    child: Text('${(progress * 100).toStringAsFixed(0)}%',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white))),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const Text('Target',
                    style: TextStyle(fontSize: 11, color: AppTheme.grey600)),
                Text(
                    '₹${(displayGoal.targetAmount / 100000).toStringAsFixed(1)}L',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ]),
            ]),
            const SizedBox(height: UIConstants.spacing16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: AppTheme.grey200,
                valueColor: AlwaysStoppedAnimation<Color>(
                    progress >= 1.0 ? Colors.green : AppTheme.primaryColor),
              ),
            ),
          ])),
          const SizedBox(height: UIConstants.spacing16),

          // Details
          _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Details',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900)),
            const SizedBox(height: UIConstants.spacing12),
            _detailRow('Deadline', displayGoal.deadline),
            _detailRow('Remaining',
                '₹${((displayGoal.targetAmount - displayGoal.currentAmount).clamp(0, double.infinity) / 100000).toStringAsFixed(1)}L'),
            if (displayGoal.fundingChannels.isNotEmpty)
              _detailRow(
                  'Funding', displayGoal.fundingChannels.join(', ')),
          ])),
        ]),
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
        ),
        child: child,
      );

  Widget _detailRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          Text(value,
              style: const TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600)),
        ]),
      );
}

// ==================== CREATE GOAL SCREEN ====================

class CreateGoalScreen extends ConsumerStatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  ConsumerState<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends ConsumerState<CreateGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _targetCtrl = TextEditingController();
  final _currentCtrl = TextEditingController(text: '0');
  final _deadlineCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _targetCtrl.dispose();
    _currentCtrl.dispose();
    _deadlineCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final result = await ref.read(investmentGoalsProvider.notifier).createGoal(
          name: _nameCtrl.text.trim(),
          targetAmount: double.parse(_targetCtrl.text),
          currentAmount: double.tryParse(_currentCtrl.text) ?? 0,
          deadline: _deadlineCtrl.text.trim(),
          fundingChannels: [],
        );

    setState(() => _loading = false);

    if (!mounted) return;
    result.fold(
      (f) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(f.message))),
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Goal created successfully!')));
        context.pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Create New Goal'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _field('Goal Name', 'e.g., Dream Vacation', _nameCtrl,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: UIConstants.spacing12),
            _field('Target Amount (₹)', '500000', _targetCtrl,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Required';
                  if (double.tryParse(v) == null) return 'Invalid number';
                  return null;
                }),
            const SizedBox(height: UIConstants.spacing12),
            _field('Current Amount (₹)', '0', _currentCtrl,
                keyboardType: TextInputType.number),
            const SizedBox(height: UIConstants.spacing12),
            _field('Deadline', 'YYYY-MM-DD', _deadlineCtrl,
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
                    : const Text('Create Goal'),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController ctrl, {
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(fontSize: 12, color: AppTheme.grey600)),
      const SizedBox(height: UIConstants.spacing8),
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
        ),
      ),
    ]);
  }
}
