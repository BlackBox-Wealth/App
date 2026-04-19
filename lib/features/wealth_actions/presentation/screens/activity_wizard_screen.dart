import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/providers/wealth_activities_providers.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/widgets/activity_form_widgets.dart';

/// Multi-step activity wizard screen
class ActivityWizardScreen extends ConsumerStatefulWidget {
  final WealthActivity activity;

  const ActivityWizardScreen({
    Key? key,
    required this.activity,
  }) : super(key: key);

  @override
  ConsumerState<ActivityWizardScreen> createState() =>
      _ActivityWizardScreenState();
}

class _ActivityWizardScreenState extends ConsumerState<ActivityWizardScreen> {
  late int currentStepIndex;
  late Map<String, dynamic> formData;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    currentStepIndex = widget.activity.currentStepIndex;
    formData = {...widget.activity.data};
    _pageController = PageController(initialPage: currentStepIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _updateFormData(String fieldName, dynamic value) {
    setState(() {
      formData[fieldName] = value;
    });
  }

  Future<void> _nextStep() async {
    if (currentStepIndex < widget.activity.steps.length - 1) {
      // Save current step
      await _saveStepData();

      // Go to next step
      setState(() {
        currentStepIndex++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Complete activity
      await _completeActivity();
    }
  }

  Future<void> _previousStep() async {
    if (currentStepIndex > 0) {
      setState(() {
        currentStepIndex--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _saveStepData() async {
    final notifier =
        ref.read(activityOperationProvider(widget.activity.userId).notifier);
    await notifier.updateStep(
      activityId: widget.activity.id,
      stepIndex: currentStepIndex,
      stepData: formData,
    );
  }

  Future<void> _completeActivity() async {
    // Save final step
    await _saveStepData();

    // Mark as completed
    final notifier =
        ref.read(activityOperationProvider(widget.activity.userId).notifier);
    await notifier.complete(activityId: widget.activity.id);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎉 ${widget.activity.title} completed!'),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  Future<void> _abandonActivity() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Abandon Activity?'),
        content: const Text(
          'Are you sure you want to abandon this activity? You can restart it anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Abandon'),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      final notifier =
          ref.read(activityOperationProvider(widget.activity.userId).notifier);
      await notifier.abandon(activityId: widget.activity.id);

      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = widget.activity.steps[currentStepIndex];
    final totalSteps = widget.activity.steps.length;
    final completionPercentage = (currentStepIndex + 1) / totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.activity.typeDisplay),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: _abandonActivity,
            tooltip: 'Abandon activity',
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          LinearProgressIndicator(
            value: completionPercentage,
            minHeight: 6,
          ),
          // Step counter
          Padding(
            padding: const EdgeInsets.all(UIConstants.spacingMedium),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Step ${currentStep.displayNumber} of $totalSteps',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
                Text(
                  '${(completionPercentage * 100).toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                ),
              ],
            ),
          ),
          // Step content
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  currentStepIndex = index;
                });
              },
              itemCount: totalSteps,
              itemBuilder: (context, index) {
                return _buildStepContent(widget.activity.steps[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(currentStepIndex, totalSteps),
    );
  }

  Widget _buildStepContent(ActivityStep step) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step title
          Text(
            step.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingSmall),
          // Step description
          Text(
            step.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: UIConstants.spacingLarge),
          // Step form
          if (step.type == 'input_form')
            ActivityFormField(
              step: step,
              currentValues: formData,
              onValueChanged: _updateFormData,
            )
          else if (step.type == 'selection')
            ActivitySelectionField(
              step: step,
              currentValue: formData[step.fields['field_name']],
              onValueChanged: _updateFormData,
            )
          else if (step.type == 'confirmation')
            _buildConfirmationStep(step)
          else
            _buildSummaryStep(step),
          const SizedBox(height: UIConstants.spacingLarge),
          // Help text
          if (step.helpText != null)
            Container(
              padding: const EdgeInsets.all(UIConstants.spacingMedium),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(UIConstants.borderRadius),
                border: Border.all(
                  color: Colors.blue.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info, color: Colors.blue, size: 20),
                  const SizedBox(width: UIConstants.spacingSmall),
                  Expanded(
                    child: Text(
                      step.helpText!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildConfirmationStep(ActivityStep step) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(UIConstants.spacingMedium),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(UIConstants.borderRadius),
            border: Border.all(color: Colors.green),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 28),
                  const SizedBox(width: UIConstants.spacingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Review Your Details',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: UIConstants.spacingSmall),
                        Text(
                          'Please verify all information before confirming',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: UIConstants.spacingMedium),
              // Show form data summary
              for (final entry in formData.entries)
                Padding(
                  padding:
                      const EdgeInsets.only(bottom: UIConstants.spacingSmall),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        entry.key.replaceAll('_', ' '),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        entry.value.toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
              if (step.fields['show_tax_benefit'] ?? false) ...[
                const SizedBox(height: UIConstants.spacingMedium),
                Container(
                  padding: const EdgeInsets.all(UIConstants.spacingMedium),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.borderRadius),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Potential Tax Savings',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: UIConstants.spacingSmall),
                      Text(
                        '₹${(step.fields['estimated_tax_saved'] ?? 0).toStringAsFixed(0)}',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryStep(ActivityStep step) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(UIConstants.borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.celebration, color: Colors.blue, size: 32),
              const SizedBox(width: UIConstants.spacingMedium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Activity Summary',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      'Your settings have been saved',
                      style: Theme.of(context).textTheme.bodySmall,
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

  Widget _buildBottomBar(int currentIndex, int totalSteps) {
    final isFirstStep = currentIndex == 0;
    final isLastStep = currentIndex == totalSteps - 1;

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacingMedium),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
      ),
      child: Row(
        children: [
          if (!isFirstStep)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                child: const Text('Back'),
              ),
            )
          else
            const SizedBox.shrink(),
          if (!isFirstStep) const SizedBox(width: UIConstants.spacingMedium),
          Expanded(
            child: ElevatedButton(
              onPressed: _nextStep,
              child: Text(isLastStep ? 'Complete' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }
}
