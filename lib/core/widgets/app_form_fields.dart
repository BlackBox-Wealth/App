/// Form input widgets
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../app/theme/app_theme.dart';

// ==================== Text Input Field ====================

class AppTextInputField extends StatefulWidget {
  final String label;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final int maxLines;
  final int? maxLength;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final TextInputAction textInputAction;
  final bool isPassword;
  final bool isRequired;

  const AppTextInputField({
    required this.label,
    required this.controller,
    this.hintText,
    this.validator,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.textInputAction = TextInputAction.next,
    this.isPassword = false,
    this.isRequired = false,
  });

  @override
  State<AppTextInputField> createState() => _AppTextInputFieldState();
}

class _AppTextInputFieldState extends State<AppTextInputField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (widget.isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        TextFormField(
          controller: widget.controller,
          obscureText: _obscureText,
          keyboardType: widget.keyboardType,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          maxLength: widget.maxLength,
          validator: widget.validator,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction,
          decoration: InputDecoration(
            hintText: widget.hintText ?? 'Enter ${widget.label.toLowerCase()}',
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon)
                : null,
            suffixIcon: widget.isPassword
                ? GestureDetector(
                    onTap: () => setState(() => _obscureText = !_obscureText),
                    child: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : widget.suffixIcon != null
                ? GestureDetector(
                    onTap: widget.onSuffixIconPressed,
                    child: Icon(widget.suffixIcon),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: UIConstants.borderRadiusMedium,
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== Currency Input Field ====================

class CurrencyInputField extends StatelessWidget {
  final String label;
  final String currency;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool isRequired;

  const CurrencyInputField({
    required this.label,
    this.currency = '₹',
    required this.controller,
    this.validator,
    this.onChanged,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        TextFormField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: validator,
          onChanged: onChanged,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
          ],
          decoration: InputDecoration(
            prefixText: '$currency ',
            hintText: '0.00',
            border: OutlineInputBorder(
              borderRadius: UIConstants.borderRadiusMedium,
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== Date Picker Field ====================

class DatePickerField extends StatefulWidget {
  final String label;
  final DateTime? initialDate;
  final ValueChanged<DateTime?> onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool isRequired;

  const DatePickerField({
    required this.label,
    required this.onChanged,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.isRequired = false,
  });

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (widget.isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _selectedDate ?? widget.lastDate ?? DateTime.now(),
              firstDate:
                  widget.firstDate ?? DateTime(DateTime.now().year - 100),
              lastDate: widget.lastDate ?? DateTime.now(),
            );
            if (picked != null) {
              setState(() => _selectedDate = picked);
              widget.onChanged(picked);
            }
          },
          child: Container(
            padding: UIConstants.paddingStandard,
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.grey300),
              borderRadius: UIConstants.borderRadiusMedium,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDate != null
                      ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                      : 'Select date',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _selectedDate != null
                        ? AppTheme.grey900
                        : AppTheme.grey500,
                  ),
                ),
                const Icon(Icons.calendar_today, color: AppTheme.primaryColor),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== Phone Number Field ====================

class PhoneNumberField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final String countryCode;
  final bool isRequired;

  const PhoneNumberField({
    required this.label,
    required this.controller,
    this.validator,
    this.onChanged,
    this.countryCode = '+91',
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        Row(
          children: [
            Container(
              padding: UIConstants.paddingHorizontalMedium,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.grey300),
                borderRadius: UIConstants.borderRadiusMedium,
              ),
              child: Text(
                countryCode,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: UIConstants.spacing8),
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                validator: validator,
                onChanged: onChanged,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: '9876543210',
                  border: OutlineInputBorder(
                    borderRadius: UIConstants.borderRadiusMedium,
                  ),
                  counterText: '',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ==================== PIN/MPIN Field ====================

class PINField extends StatelessWidget {
  final String label;
  final int length;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onCompleted;
  final bool isRequired;

  const PINField({
    required this.label,
    required this.controller,
    this.length = 4,
    this.validator,
    this.onCompleted,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        TextFormField(
          controller: controller,
          obscureText: true,
          maxLength: length,
          keyboardType: TextInputType.number,
          validator: validator,
          textAlign: TextAlign.center,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: '•' * length,
            counterText: '',
            border: OutlineInputBorder(
              borderRadius: UIConstants.borderRadiusMedium,
            ),
          ),
          onChanged: (value) {
            if (value.length == length) {
              onCompleted?.call(value);
            }
          },
        ),
      ],
    );
  }
}

// ==================== Dropdown Field ====================

class DropdownField<T> extends StatefulWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final String? hint;
  final bool isRequired;

  const DropdownField({
    required this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.validator,
    this.hint,
    this.isRequired = false,
  });

  @override
  State<DropdownField<T>> createState() => _DropdownFieldState<T>();
}

class _DropdownFieldState<T> extends State<DropdownField<T>> {
  late T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (widget.isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: AppTheme.dangerColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: UIConstants.spacing8),
        DropdownButtonFormField<T>(
          value: _selectedValue,
          items: widget.items,
          onChanged: (value) {
            setState(() => _selectedValue = value);
            widget.onChanged?.call(value);
          },
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hint ?? 'Select ${widget.label.toLowerCase()}',
            border: OutlineInputBorder(
              borderRadius: UIConstants.borderRadiusMedium,
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== Checkbox Field ====================

class CheckboxField extends StatefulWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isRequired;

  const CheckboxField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
  });

  @override
  State<CheckboxField> createState() => _CheckboxFieldState();
}

class _CheckboxFieldState extends State<CheckboxField> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: _value,
          onChanged: (value) {
            setState(() => _value = value ?? false);
            widget.onChanged(_value);
          },
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => _value = !_value);
              widget.onChanged(_value);
            },
            child: Text(
              widget.label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
        if (widget.isRequired)
          const Text(
            ' *',
            style: TextStyle(
              color: AppTheme.dangerColor,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}

// ==================== Radio Field ====================

class RadioField<T> extends StatefulWidget {
  final String label;
  final T value;
  final T groupValue;
  final ValueChanged<T?> onChanged;
  final bool isRequired;

  const RadioField({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.isRequired = false,
  });

  @override
  State<RadioField<T>> createState() => _RadioFieldState<T>();
}

class _RadioFieldState<T> extends State<RadioField<T>> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Radio<T>(
          value: widget.value,
          groupValue: widget.groupValue,
          onChanged: widget.onChanged,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => widget.onChanged(widget.value),
            child: Text(
              widget.label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
        if (widget.isRequired)
          const Text(
            ' *',
            style: TextStyle(
              color: AppTheme.dangerColor,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}
