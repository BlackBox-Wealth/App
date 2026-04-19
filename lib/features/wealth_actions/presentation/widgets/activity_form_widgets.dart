import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_activity.dart';

/// Widget for displaying and capturing form field input
class ActivityFormField extends StatefulWidget {
  final ActivityStep step;
  final Map<String, dynamic> currentValues;
  final Function(String fieldName, dynamic value) onValueChanged;

  const ActivityFormField({
    Key? key,
    required this.step,
    required this.currentValues,
    required this.onValueChanged,
  }) : super(key: key);

  @override
  State<ActivityFormField> createState() => _ActivityFormFieldState();
}

class _ActivityFormFieldState extends State<ActivityFormField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final fieldName = widget.step.fields['field_name'] ?? '';
    _controller = TextEditingController(
      text: widget.currentValues[fieldName]?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fieldType = widget.step.fields['field_type'] ?? 'text';
    final fieldName = widget.step.fields['field_name'] ?? '';
    final fieldLabel = widget.step.fields['field_label'] ?? widget.step.title;

    switch (fieldType) {
      case 'currency':
        return _buildCurrencyField(fieldName, fieldLabel);
      case 'date':
        return _buildDateField(fieldName, fieldLabel);
      case 'currency_list':
        return _buildCurrencyList();
      case 'allocation_slider':
        return _buildAllocationSlider();
      default:
        return _buildTextField(fieldName, fieldLabel);
    }
  }

  Widget _buildTextField(String fieldName, String fieldLabel) {
    return TextFormField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: fieldLabel,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.borderRadius),
        ),
        prefixIcon: const Icon(Icons.info_outline),
      ),
      validator: (value) {
        if (widget.step.required && (value?.isEmpty ?? true)) {
          return 'This field is required';
        }
        return null;
      },
      onChanged: (value) {
        widget.onValueChanged(fieldName, value);
      },
    );
  }

  Widget _buildCurrencyField(String fieldName, String fieldLabel) {
    final minimum = widget.step.fields['minimum'] ?? 0;
    final maximum = widget.step.fields['maximum'] ?? 1000000;
    final defaultValue = widget.step.fields['default'] ?? 5000;
    final currentValue = double.tryParse(
          widget.currentValues[fieldName]?.toString() ?? '',
        ) ??
        defaultValue.toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldLabel,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: UIConstants.spacingSmall),
        Container(
          padding: const EdgeInsets.all(UIConstants.spacingMedium),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(UIConstants.borderRadius),
            border: Border.all(color: Colors.blue, width: 1.5),
          ),
          child: Column(
            children: [
              Text(
                '₹${currentValue.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
              ),
              const SizedBox(height: UIConstants.spacingMedium),
              Slider(
                value: currentValue,
                min: minimum.toDouble(),
                max: maximum.toDouble(),
                divisions: ((maximum - minimum) / 500).toInt(),
                activeColor: Colors.blue,
                inactiveColor: Colors.blue.withOpacity(0.2),
                label: '₹${currentValue.toStringAsFixed(0)}',
                onChanged: (value) {
                  setState(() {});
                  widget.onValueChanged(fieldName, value);
                },
              ),
              const SizedBox(height: UIConstants.spacingSmall),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '₹${minimum.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '₹${maximum.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (widget.step.helpText != null) ...[
          const SizedBox(height: UIConstants.spacingSmall),
          Text(
            widget.step.helpText!,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Colors.grey),
          ),
        ],
      ],
    );
  }

  Widget _buildDateField(String fieldName, String fieldLabel) {
    final currentDate = widget.currentValues[fieldName] as DateTime? ??
        DateTime.now().add(
          Duration(days: widget.step.fields['default_offset_days'] ?? 7),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldLabel,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: UIConstants.spacingSmall),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.spacingMedium,
            vertical: UIConstants.spacingSmall,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(UIConstants.borderRadius),
          ),
          child: InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: currentDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (picked != null) {
                widget.onValueChanged(fieldName, picked);
              }
            },
            child: Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.blue),
                const SizedBox(width: UIConstants.spacingSmall),
                Text(
                  '${currentDate.day}/${currentDate.month}/${currentDate.year}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrencyList() {
    final categories = widget.step.fields['categories'] ?? [];
    final Map<String, double> budgets = {...?widget.currentValues['budgets']};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final category in categories as List)
          Padding(
            padding: const EdgeInsets.only(bottom: UIConstants.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      category['label'] ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      'Current: ₹${category['current']}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacingSmall),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Suggested: ₹${category['suggested']}',
                    prefixText: '₹ ',
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(UIConstants.borderRadius),
                    ),
                  ),
                  onChanged: (value) {
                    final amount = double.tryParse(value) ?? 0;
                    budgets[category['name']] = amount;
                    widget.onValueChanged('budgets', budgets);
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildAllocationSlider() {
    final totalBudget = widget.step.fields['total_budget'] ?? 150000.0;
    final options = widget.step.fields['options'] ?? [];
    Map<String, double> allocations = {...?widget.currentValues['allocations']};

    // Initialize allocations evenly
    if (allocations.isEmpty) {
      final perOption = totalBudget / options.length;
      for (final option in options) {
        allocations[option] = perOption;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Total Budget: ₹${totalBudget.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        for (final option in options as List)
          Padding(
            padding: const EdgeInsets.only(bottom: UIConstants.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  option,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: UIConstants.spacingSmall),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: allocations[option] ?? 0,
                        min: 0,
                        max: totalBudget,
                        onChanged: (value) {
                          allocations[option] = value;
                          widget.onValueChanged('allocations', allocations);
                          setState(() {});
                        },
                      ),
                    ),
                    const SizedBox(width: UIConstants.spacingSmall),
                    Text(
                      '₹${(allocations[option] ?? 0).toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        const SizedBox(height: UIConstants.spacingMedium),
        Container(
          padding: const EdgeInsets.all(UIConstants.spacingMedium),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(UIConstants.borderRadius),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Remaining',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '₹${(totalBudget - (allocations.values.fold<double>(0, (a, b) => a + b))).toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void didUpdateWidget(ActivityFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentValues != widget.currentValues) {
      final fieldName = widget.step.fields['field_name'] ?? '';
      _controller.text = widget.currentValues[fieldName]?.toString() ?? '';
    }
  }
}

/// Widget for displaying selection options
class ActivitySelectionField extends StatefulWidget {
  final ActivityStep step;
  final dynamic currentValue;
  final Function(String fieldName, dynamic value) onValueChanged;

  const ActivitySelectionField({
    Key? key,
    required this.step,
    required this.currentValue,
    required this.onValueChanged,
  }) : super(key: key);

  @override
  State<ActivitySelectionField> createState() => _ActivitySelectionFieldState();
}

class _ActivitySelectionFieldState extends State<ActivitySelectionField> {
  late List<dynamic> selectedValues;

  @override
  void initState() {
    super.initState();
    final isMultiSelect = widget.step.fields['multi_select'] ?? false;
    if (isMultiSelect) {
      selectedValues = widget.currentValue is List ? widget.currentValue : [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final options = widget.step.fields['options'] ?? [];
    final isMultiSelect = widget.step.fields['multi_select'] ?? false;
    final fieldName = widget.step.fields['field_name'] ?? '';

    if (isMultiSelect) {
      return Column(
        children: [
          for (final option in options as List)
            Padding(
              padding: const EdgeInsets.only(bottom: UIConstants.spacingSmall),
              child: _buildCheckboxTile(option, fieldName),
            ),
        ],
      );
    }

    return Column(
      children: [
        for (final option in options as List)
          Padding(
            padding: const EdgeInsets.only(bottom: UIConstants.spacingSmall),
            child: _buildRadioTile(option, fieldName),
          ),
      ],
    );
  }

  Widget _buildCheckboxTile(Map<String, dynamic> option, String fieldName) {
    final value = option['value'];
    final isSelected = selectedValues.contains(value);

    return CheckboxListTile(
      title: Text(option['label'] ?? ''),
      subtitle: Text(option['description'] ?? ''),
      value: isSelected,
      onChanged: (checked) {
        setState(() {
          if (checked ?? false) {
            selectedValues.add(value);
          } else {
            selectedValues.remove(value);
          }
        });
        widget.onValueChanged(fieldName, selectedValues);
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UIConstants.borderRadius),
      ),
      tileColor: isSelected ? Colors.blue.withOpacity(0.1) : null,
    );
  }

  Widget _buildRadioTile(Map<String, dynamic> option, String fieldName) {
    final value = option['value'];
    final isSelected = widget.currentValue == value;

    return RadioListTile<dynamic>(
      title: Text(option['label'] ?? ''),
      subtitle: Text(option['description'] ?? ''),
      value: value,
      groupValue: widget.currentValue,
      onChanged: (selected) {
        widget.onValueChanged(fieldName, selected);
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UIConstants.borderRadius),
      ),
      tileColor: isSelected ? Colors.blue.withOpacity(0.1) : null,
    );
  }
}
