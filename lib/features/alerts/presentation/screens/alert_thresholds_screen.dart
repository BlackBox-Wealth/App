import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/alert_threshold.dart';
import '../providers/alert_providers.dart';

const String userId = 'user_123'; // TODO: Get from auth provider

class AlertThresholdsScreen extends ConsumerStatefulWidget {
  const AlertThresholdsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AlertThresholdsScreen> createState() =>
      _AlertThresholdsScreenState();
}

class _AlertThresholdsScreenState extends ConsumerState<AlertThresholdsScreen> {
  @override
  Widget build(BuildContext context) {
    final thresholdsAsync = ref.watch(alertThresholdsProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Thresholds'),
        elevation: 0,
      ),
      body: thresholdsAsync.when(
        data: (thresholds) => thresholds.isEmpty
            ? const Center(
                child: Text('No thresholds configured'),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: thresholds.length,
                itemBuilder: (context, index) {
                  final threshold = thresholds[index];
                  return _ThresholdCard(
                    threshold: threshold,
                    onEdit: () =>
                        _showEditThresholdDialog(context, threshold, ref),
                    onDelete: () =>
                        _showDeleteConfirmation(context, threshold, ref),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error loading thresholds: $error'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateThresholdDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCreateThresholdDialog(BuildContext context, WidgetRef ref) {
    // TODO: Implement create threshold dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create threshold feature coming soon')),
    );
  }

  void _showEditThresholdDialog(
    BuildContext context,
    AlertThreshold threshold,
    WidgetRef ref,
  ) {
    final thresholdController = TextEditingController(
      text: threshold.threshold.toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Threshold'),
        content: TextField(
          controller: thresholdController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Threshold Amount',
            prefixText: '₹ ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final newAmount = double.parse(thresholdController.text);
              final updated = threshold.copyWith(threshold: newAmount);
              final notifier =
                  ref.read(alertThresholdsProvider(userId).notifier);
              await notifier.updateThreshold(updated);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Threshold updated')),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(
    BuildContext context,
    AlertThreshold threshold,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Threshold?'),
        content: Text('Delete threshold: ${threshold.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final notifier =
                  ref.read(alertThresholdsProvider(userId).notifier);
              await notifier.deleteThreshold(threshold.id);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Threshold deleted')),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _ThresholdCard extends StatelessWidget {
  final AlertThreshold threshold;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ThresholdCard({
    required this.threshold,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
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
                      Text(
                        threshold.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        threshold.typeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(
                    threshold.isActive ? 'Active' : 'Inactive',
                  ),
                  backgroundColor:
                      threshold.isActive ? Colors.green[100] : Colors.grey[200],
                  labelStyle: TextStyle(
                    color: threshold.isActive
                        ? Colors.green[800]
                        : Colors.grey[800],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${threshold.currency} ${threshold.threshold.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    if (threshold.category != null)
                      Text(
                        'Category: ${threshold.category}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: onEdit,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
