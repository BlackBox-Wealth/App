import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

class LockScreen extends ConsumerStatefulWidget {
  final VoidCallback onUnlocked;
  const LockScreen({super.key, required this.onUnlocked});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen>
    with SingleTickerProviderStateMixin {
  String _enteredPin = '';
  bool _showError = false;
  bool _biometricAvailable = false;
  bool _biometricEnabled = false;
  bool _loading = true;
  int _attempts = 0;

  late AnimationController _shakeCtrl;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _shakeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeCtrl, curve: Curves.elasticOut),
    );
    _init();
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    final lockService = ref.read(appLockServiceProvider);
    final bioAvailable = await lockService.isBiometricAvailable();
    final bioEnabled = lockService.isBiometricEnabled();
    if (!mounted) return;
    setState(() {
      _biometricAvailable = bioAvailable;
      _biometricEnabled = bioEnabled;
      _loading = false;
    });
    if (bioAvailable && bioEnabled) {
      await Future.delayed(const Duration(milliseconds: 300));
      _tryBiometric();
    }
  }

  Future<void> _tryBiometric() async {
    final lockService = ref.read(appLockServiceProvider);
    final success = await lockService.authenticateWithBiometrics();
    if (success && mounted) widget.onUnlocked();
  }

  void _onDigit(String digit) {
    if (_enteredPin.length >= 6) return;
    HapticFeedback.lightImpact();
    setState(() {
      _enteredPin += digit;
      _showError = false;
    });
    if (_enteredPin.length == 4) {
      Future.delayed(const Duration(milliseconds: 80), _verifyPin);
    }
  }

  void _onDelete() {
    if (_enteredPin.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
      _showError = false;
    });
  }

  Future<void> _verifyPin() async {
    final lockService = ref.read(appLockServiceProvider);
    final valid = await lockService.verifyMpin(_enteredPin);
    if (!mounted) return;
    if (valid) {
      HapticFeedback.mediumImpact();
      widget.onUnlocked();
    } else {
      _attempts++;
      HapticFeedback.vibrate();
      _shakeCtrl.forward(from: 0);
      setState(() {
        _enteredPin = '';
        _showError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        backgroundColor: AppTheme.primaryDark,
        body: Center(child: CircularProgressIndicator(color: Colors.white38)),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),
            const Icon(Icons.account_balance_rounded, color: Colors.white70, size: 40),
            const SizedBox(height: 16),
            const Text(
              'WealthVault',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              (_biometricAvailable && _biometricEnabled)
                  ? 'Use biometrics or enter your MPIN'
                  : 'Enter your MPIN to continue',
              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
            ),
            const SizedBox(height: 48),
            _buildDots(),
            AnimatedOpacity(
              opacity: _showError ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  _attempts >= 5 ? 'Too many attempts.' : 'Incorrect MPIN. Try again.',
                  style: const TextStyle(color: AppTheme.dangerColor, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(height: 40),
            _buildPinPad(),
            const Spacer(),
            if (_biometricAvailable && _biometricEnabled)
              Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: TextButton.icon(
                  onPressed: _tryBiometric,
                  style: TextButton.styleFrom(foregroundColor: Colors.white60),
                  icon: const Icon(Icons.fingerprint, size: 26),
                  label: const Text('Use biometrics', style: TextStyle(fontSize: 14)),
                ),
              )
            else
              const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildDots() {
    return AnimatedBuilder(
      animation: _shakeAnim,
      builder: (context, child) {
        final dx = _shakeCtrl.isAnimating
            ? 14 * (0.5 - _shakeAnim.value).abs() * (_shakeAnim.value > 0.5 ? 1 : -1)
            : 0.0;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(4, (i) {
          final filled = i < _enteredPin.length;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 14,
            height: 14,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? AppTheme.primaryLight : Colors.white.withOpacity(0.15),
              border: Border.all(
                color: filled ? AppTheme.primaryLight : Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPinPad() {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '⌫'],
    ];
    return Column(
      children: rows
          .map((row) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: row.map(_pinButton).toList(),
              ))
          .toList(),
    );
  }

  Widget _pinButton(String label) {
    if (label.isEmpty) return const SizedBox(width: 80, height: 72);
    final isDelete = label == '⌫';
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => isDelete ? _onDelete() : _onDigit(label),
        borderRadius: BorderRadius.circular(40),
        splashColor: Colors.white12,
        highlightColor: Colors.white10,
        child: SizedBox(
          width: 80,
          height: 72,
          child: Center(
            child: isDelete
                ? const Icon(Icons.backspace_outlined, color: Colors.white60, size: 22)
                : Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
