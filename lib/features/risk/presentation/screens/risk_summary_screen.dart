import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/risk_providers.dart';

class RiskSummaryScreen extends ConsumerWidget {
  const RiskSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final riskAsync = ref.watch(riskSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Risk Summary')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(riskSummaryProvider.future),
        child: riskAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: $err'),
                ElevatedButton(
                  onPressed: () => ref.refresh(riskSummaryProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          data: (risk) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text('Overall Risk Score', style: TextStyle(fontSize: 18)),
                      const SizedBox(height: 8),
                      Text(
                        '${risk['riskScore'] ?? 0}',
                        style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                      ),
                      Text(_getRiskLevel(risk['riskScore'] ?? 0)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (risk['breakdown'] != null) ..._buildBreakdown(risk['breakdown']),
            ],
          ),
        ),
      ),
    );
  }

  String _getRiskLevel(num score) {
    if (score < 20) return 'LOW';
    if (score < 50) return 'MEDIUM';
    if (score < 80) return 'HIGH';
    return 'CRITICAL';
  }

  List<Widget> _buildBreakdown(Map<String, dynamic> breakdown) {
    return breakdown.entries.map((e) => Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(e.key),
        trailing: Text('${e.value}'),
      ),
    )).toList();
  }
}
