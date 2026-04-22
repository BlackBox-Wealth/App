import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/validator.dart';

// ==================== REUSABLE AUTH WIDGETS ====================

/// Reusable OTP Timer Widget with resend functionality
class OtpTimerWidget extends StatefulWidget {
  final int initialSeconds;
  final VoidCallback onResend;
  final Function(int)? onTick;

  const OtpTimerWidget({
    required this.initialSeconds,
    required this.onResend,
    this.onTick,
  });

  @override
  State<OtpTimerWidget> createState() => _OtpTimerWidgetState();
}

class _OtpTimerWidgetState extends State<OtpTimerWidget> {
  late int _timeRemaining;
  bool _isResendEnabled = false;

  @override
  void initState() {
    super.initState();
    _timeRemaining = widget.initialSeconds;
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _timeRemaining > 0) {
        setState(() => _timeRemaining--);
        widget.onTick?.call(_timeRemaining);
        _startTimer();
      } else if (mounted && _timeRemaining == 0) {
        setState(() => _isResendEnabled = true);
      }
    });
  }

  void _resetTimer() {
    setState(() {
      _timeRemaining = widget.initialSeconds;
      _isResendEnabled = false;
    });
    widget.onResend();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          _isResendEnabled
              ? 'Didn\'t receive OTP?'
              : 'Resend OTP in $_timeRemaining sec',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: _isResendEnabled ? AppTheme.primaryColor : AppTheme.grey600,
          ),
        ),
        if (_isResendEnabled)
          Padding(
            padding: const EdgeInsets.only(top: UIConstants.spacing12),
            child: TextButton(
              onPressed: _resetTimer,
              child: const Text('Resend OTP'),
            ),
          ),
      ],
    );
  }
}

/// Auth Screen Header with gradient background
class AuthScreenHeader extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final Widget? illustration;

  const AuthScreenHeader({this.title, this.subtitle, this.illustration});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.7),
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(
        vertical: UIConstants.spacing40,
        horizontal: UIConstants.spacing24,
      ),
      child: Column(
        children: [
          if (illustration != null) ...[
            illustration!,
            const SizedBox(height: UIConstants.spacing20),
          ],
          if (title != null)
            Text(
              title!,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          if (subtitle != null) ...[
            const SizedBox(height: UIConstants.spacing8),
            Text(
              subtitle!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// Simple form field for auth screens
class AuthFormField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final IconData? prefixIcon;
  final int? maxLength;
  final bool isRequired;

  const AuthFormField({
    required this.label,
    required this.controller,
    this.hintText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.maxLength,
    this.isRequired = false,
  });

  @override
  State<AuthFormField> createState() => _AuthFormFieldState();
}

class _AuthFormFieldState extends State<AuthFormField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: widget.label,
            style: Theme.of(context).textTheme.labelMedium,
            children: [
              if (widget.isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: AppTheme.dangerColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: UIConstants.spacing8),
        TextFormField(
          controller: widget.controller,
          obscureText: _isObscured,
          keyboardType: widget.keyboardType,
          maxLength: widget.maxLength,
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hintText ?? 'Enter ${widget.label.toLowerCase()}',
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon)
                : null,
            suffixIcon: widget.obscureText
                ? GestureDetector(
                    onTap: () => setState(() => _isObscured = !_isObscured),
                    child: Icon(
                      _isObscured ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : null,
            filled: true,
            fillColor: AppTheme.grey50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              borderSide: const BorderSide(color: AppTheme.grey200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              borderSide: const BorderSide(color: AppTheme.grey200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              borderSide: const BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
            counterText: '',
          ),
        ),
      ],
    );
  }
}

/// Action button for auth flows
class AuthActionButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const AuthActionButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: UIConstants.buttonHeightLarge,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(label),
      ),
    );
  }
}

// ==================== SCREENSHOT ====================

/// Splash Screen - App Entry Point
class SplashScreen extends ConsumerWidget {
  const SplashScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future.delayed(const Duration(seconds: 2), () {
      if (context.mounted) {
        context.go('/onboarding');
      }
    });

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryColor,
              AppTheme.primaryColor.withOpacity(0.8),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 800),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          UIConstants.radiusXL,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.security,
                        size: 60,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: UIConstants.spacing32),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 1200),
                builder: (context, value, child) {
                  return Opacity(opacity: value, child: child);
                },
                child: Column(
                  children: [
                    Text(
                      'WealthVault',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing4),
                    Text(
                      'Guardian',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white70,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: UIConstants.spacing48),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: UIConstants.spacing24),
              Text(
                'Smart Banking & Wealth Management',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== ONBOARDING SCREEN ====================

/// Onboarding Screen - Feature introduction
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen();

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  final List<_OnboardingItem> _items = [
    _OnboardingItem(
      icon: Icons.trending_up,
      title: 'Smart Wealth Management',
      description: 'Manage all your investments and wealth in one place',
    ),
    _OnboardingItem(
      icon: Icons.security,
      title: 'Bank-Grade Security',
      description: 'Advanced encryption and multi-factor authentication',
    ),
    _OnboardingItem(
      icon: Icons.flash_on,
      title: 'Instant Transactions',
      description: 'Transfer money and invest in seconds',
    ),
    _OnboardingItem(
      icon: Icons.bar_chart,
      title: 'Analytics & Insights',
      description: 'Detailed analysis of your wealth growth',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: _items.length,
              itemBuilder: (context, index) =>
                  _buildOnboardingPage(_items[index]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(UIConstants.spacing24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _items.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: UIConstants.spacing4,
                      ),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? AppTheme.primaryColor
                            : AppTheme.grey300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.spacing32),
                _currentPage == _items.length - 1
                    ? AuthActionButton(
                        label: 'Get Started',
                        onPressed: () => context.go('/login'),
                      )
                    : Row(
                        children: [
                          TextButton(
                            onPressed: () => context.go('/login'),
                            child: const Text('Skip'),
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: () => _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                            child: const Text('Next'),
                          ),
                        ],
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(_OnboardingItem item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(item.icon, size: 60, color: AppTheme.primaryColor),
        ),
        const SizedBox(height: UIConstants.spacing32),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.spacing24,
          ),
          child: Column(
            children: [
              Text(
                item.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: UIConstants.spacing16),
              Text(
                item.description,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.grey600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OnboardingItem {
  final IconData icon;
  final String title;
  final String description;

  _OnboardingItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

// ==================== LOGIN SCREEN ====================

/// Login Screen
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen();

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '9876543210');
    _passwordController = TextEditingController(text: 'TestPass@123');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Welcome Back',
              subtitle: 'Enter your credentials to continue',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.security,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'Phone Number',
                      controller: _phoneController,
                      hintText: '9876543210',
                      prefixIcon: Icons.phone_enabled,
                      keyboardType: TextInputType.phone,
                      validator: (value) => Validator.validatePhone(value),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing20),
                    AuthFormField(
                      label: 'Password',
                      controller: _passwordController,
                      hintText: 'Enter your password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Password is required';
                        }
                        return null;
                      },
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => context.go('/forgot-password'),
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Sign In',
                      onPressed: _handleLogin,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: Theme.of(context).textTheme.bodySmall,
                          children: [
                            TextSpan(
                              text: 'Create One',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppTheme.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        context.go('/otp-verification', extra: _phoneController.text);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: ${e.toString()}')),
        );
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== OTP VERIFICATION SCREEN ====================

/// OTP Verification Screen
class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String? phoneNumber;

  const OtpVerificationScreen({this.phoneNumber});

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _otpController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController(text: '123456');
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayPhone = widget.phoneNumber ?? '9876543210';

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Verify Your Phone',
              subtitle: 'Enter the 6-digit code we sent to\n+91 $displayPhone',
              illustration: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mail_outline,
                  size: 50,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'Enter OTP',
                      controller: _otpController,
                      hintText: '000000',
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      validator: (value) => Validator.validateOtp(value),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    OtpTimerWidget(
                      initialSeconds: 60,
                      onResend: () {
                        _otpController.clear();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('OTP resent successfully'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Verify OTP',
                      onPressed: _handleOtpVerification,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Change Phone Number'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleOtpVerification() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        context.go('/mpin-setup');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: ${e.toString()}')),
        );
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== MPIN SETUP SCREEN ====================

/// MPIN Setup Screen
class MpinSetupScreen extends ConsumerStatefulWidget {
  const MpinSetupScreen();

  @override
  ConsumerState<MpinSetupScreen> createState() => _MpinSetupScreenState();
}

class _MpinSetupScreenState extends ConsumerState<MpinSetupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _mpinController;
  late final TextEditingController _confirmMpinController;
  bool _isProcessing = false;
  String _step = 'create';

  @override
  void initState() {
    super.initState();
    _mpinController = TextEditingController(text: '1234');
    _confirmMpinController = TextEditingController(text: '1234');
  }

  @override
  void dispose() {
    _mpinController.dispose();
    _confirmMpinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: _step == 'create' ? 'Create MPIN' : 'Confirm MPIN',
              subtitle: _step == 'create'
                  ? 'Set a 4-6 digit secure PIN for quick transactions'
                  : 'Re-enter your MPIN to confirm',
              illustration: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.pin,
                  size: 50,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'Create MPIN',
                      controller: _mpinController,
                      hintText: '••••••',
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      obscureText: true,
                      validator: (value) => Validator.validateMPin(value),
                      isRequired: true,
                    ),
                    if (_step == 'confirm') ...[
                      const SizedBox(height: UIConstants.spacing20),
                      AuthFormField(
                        label: 'Confirm MPIN',
                        controller: _confirmMpinController,
                        hintText: '••••••',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        obscureText: true,
                        validator: (value) => Validator.validateMPin(value),
                        isRequired: true,
                      ),
                    ],
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: _step == 'create' ? 'Continue' : 'Confirm MPIN',
                      onPressed: _handleMpinSetup,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing24),
                    Container(
                      padding: const EdgeInsets.all(UIConstants.spacing12),
                      decoration: BoxDecoration(
                        color: AppTheme.infoColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          UIConstants.radiusMedium,
                        ),
                        border: Border.all(color: AppTheme.infoColor),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info,
                            color: AppTheme.infoColor,
                            size: 20,
                          ),
                          const SizedBox(width: UIConstants.spacing12),
                          Expanded(
                            child: Text(
                              'Never share your MPIN with anyone',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: AppTheme.infoColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleMpinSetup() async {
    if (!_formKey.currentState!.validate()) return;

    if (_step == 'create') {
      setState(() => _step = 'confirm');
      _confirmMpinController.clear();
    } else {
      if (_mpinController.text != _confirmMpinController.text) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('MPINs do not match')));
        return;
      }

      setState(() => _isProcessing = true);

      try {
        await Future.delayed(const Duration(seconds: 2));

        if (mounted) {
          context.go('/biometric-setup');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Setup failed: ${e.toString()}')),
          );
          setState(() => _isProcessing = false);
        }
      }
    }
  }
}

// ==================== MPIN LOGIN SCREEN ====================

/// MPIN Login Screen - Quick access with MPIN
class MpinLoginScreen extends ConsumerStatefulWidget {
  const MpinLoginScreen();

  @override
  ConsumerState<MpinLoginScreen> createState() => _MpinLoginScreenState();
}

class _MpinLoginScreenState extends ConsumerState<MpinLoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _mpinController;
  bool _isProcessing = false;
  int _failedAttempts = 0;
  bool _isLocked = false;

  @override
  void initState() {
    super.initState();
    _mpinController = TextEditingController(text: '1234');
  }

  @override
  void dispose() {
    _mpinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Enter MPIN',
              subtitle: 'Quick access to your WealthVault account',
              illustration: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.pin,
                  size: 50,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'MPIN',
                      controller: _mpinController,
                      hintText: '••••••',
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      obscureText: true,
                      validator: (value) => Validator.validateMPin(value),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    if (_isLocked)
                      Container(
                        padding: const EdgeInsets.all(UIConstants.spacing12),
                        decoration: BoxDecoration(
                          color: AppTheme.dangerColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            UIConstants.radiusMedium,
                          ),
                          border: Border.all(color: AppTheme.dangerColor),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.lock,
                              color: AppTheme.dangerColor,
                              size: 20,
                            ),
                            const SizedBox(width: UIConstants.spacing12),
                            Expanded(
                              child: Text(
                                'Too many failed attempts. Try again later.',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: AppTheme.dangerColor),
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (_failedAttempts > 0)
                      Padding(
                        padding: const EdgeInsets.only(
                          top: UIConstants.spacing16,
                        ),
                        child: Text(
                          'Attempts remaining: ${3 - _failedAttempts}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: _failedAttempts >= 2
                                    ? AppTheme.warningColor
                                    : AppTheme.grey600,
                              ),
                        ),
                      ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Login',
                      onPressed: _isLocked ? null : _handleMpinLogin,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/forgot-password'),
                        child: const Text('Forgot MPIN?'),
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Login with Password'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleMpinLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (_mpinController.text == '1234') {
        if (mounted) {
          _failedAttempts = 0;
          context.go('/home');
        }
      } else {
        setState(() => _failedAttempts++);

        if (_failedAttempts >= 3) {
          setState(() => _isLocked = true);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Account locked. Try again after 15 minutes.'),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Invalid MPIN')));
          }
        }
        setState(() => _isProcessing = false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: ${e.toString()}')),
        );
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== BIOMETRIC SETUP SCREEN ====================

/// Biometric Setup Screen
class BiometricSetupScreen extends ConsumerStatefulWidget {
  const BiometricSetupScreen();

  @override
  ConsumerState<BiometricSetupScreen> createState() =>
      _BiometricSetupScreenState();
}

class _BiometricSetupScreenState extends ConsumerState<BiometricSetupScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Secure & Fast Login',
              subtitle: 'Use Face ID or Fingerprint for quick access',
              illustration: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.fingerprint,
                  size: 70,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBenefit(
                    Icons.speed,
                    'Faster Login',
                    'Access your account in seconds',
                  ),
                  const SizedBox(height: UIConstants.spacing20),
                  _buildBenefit(
                    Icons.lock,
                    'More Secure',
                    'Your biometric data is encrypted locally',
                  ),
                  const SizedBox(height: UIConstants.spacing20),
                  _buildBenefit(
                    Icons.check_circle,
                    'Convenient',
                    'No need to remember another password',
                  ),
                  const SizedBox(height: UIConstants.spacing40),
                  AuthActionButton(
                    label: 'Enable Biometric',
                    onPressed: _handleBiometricSetup,
                    isLoading: _isProcessing,
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  SizedBox(
                    width: double.infinity,
                    height: UIConstants.buttonHeightLarge,
                    child: OutlinedButton(
                      onPressed: _isProcessing ? null : _skipBiometricSetup,
                      child: const Text('Skip for Now'),
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing24),
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing12),
                    decoration: BoxDecoration(
                      color: AppTheme.successColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        UIConstants.radiusMedium,
                      ),
                      border: Border.all(color: AppTheme.successColor),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.shield,
                          color: AppTheme.successColor,
                          size: 20,
                        ),
                        const SizedBox(width: UIConstants.spacing12),
                        Expanded(
                          child: Text(
                            'Your biometric data is never sent to servers',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppTheme.successColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefit(IconData icon, String title, String description) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppTheme.primaryColor),
        ),
        const SizedBox(width: UIConstants.spacing16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: UIConstants.spacing2),
              Text(
                description,
                style: const TextStyle(fontSize: 12, color: AppTheme.grey600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _handleBiometricSetup() async {
    setState(() => _isProcessing = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        // Save session before navigating to dashboard
        final sessionManager = ref.read(sessionManagerProvider);
        await sessionManager.saveSession(
          userId: 'user_001',
          token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
        );

        if (mounted) {
          context.go('/home');
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Setup failed: ${e.toString()}')),
        );
        setState(() => _isProcessing = false);
      }
    }
  }

  void _skipBiometricSetup() {
    // Save session before navigating to dashboard
    final sessionManager = ref.read(sessionManagerProvider);
    sessionManager.saveSession(
      userId: 'user_001',
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );

    // Navigate without awaiting
    context.go('/home');
  }
}

// ==================== FORGOT PASSWORD SCREEN ====================

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen();

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '9876543210');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Reset Password',
              subtitle: 'Enter your phone number to reset your password',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.lock_reset,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'Phone Number',
                      controller: _phoneController,
                      hintText: '9876543210',
                      keyboardType: TextInputType.phone,
                      validator: (value) => Validator.validatePhone(value),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Send Reset Link',
                      onPressed: _handleForgotPassword,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Back to Login'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleForgotPassword() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        context.go('/otp-verification', extra: _phoneController.text);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed: ${e.toString()}')));
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== FORGOT USERNAME SCREEN ====================

class ForgotUsernameScreen extends ConsumerStatefulWidget {
  const ForgotUsernameScreen();

  @override
  ConsumerState<ForgotUsernameScreen> createState() =>
      _ForgotUsernameScreenState();
}

class _ForgotUsernameScreenState extends ConsumerState<ForgotUsernameScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '9876543210');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Recover Username',
              subtitle: 'Enter your phone number to recover your username',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.person_search,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthFormField(
                      label: 'Phone Number',
                      controller: _phoneController,
                      hintText: '9876543210',
                      keyboardType: TextInputType.phone,
                      validator: (value) => Validator.validatePhone(value),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Recover Username',
                      onPressed: _handleForgotUsername,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Back to Login'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleForgotUsername() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username: sa**ju (check SMS)')),
        );
        setState(() => _isProcessing = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }
}

// ==================== DEVICE VERIFICATION SCREEN ====================

class DeviceVerificationScreen extends ConsumerStatefulWidget {
  const DeviceVerificationScreen();

  @override
  ConsumerState<DeviceVerificationScreen> createState() =>
      _DeviceVerificationScreenState();
}

class _DeviceVerificationScreenState
    extends ConsumerState<DeviceVerificationScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Verify Device',
              subtitle: 'Complete verification to continue',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.verified_user,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    decoration: BoxDecoration(
                      color: AppTheme.infoColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        UIConstants.radiusMedium,
                      ),
                      border: Border.all(color: AppTheme.infoColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'New device detected:',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: UIConstants.spacing8),
                        Text(
                          'Device: iPhone 14',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          'OS: iOS 17.4',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          'IP: 192.168.1.1',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing32),
                  AuthActionButton(
                    label: 'Verify with OTP',
                    onPressed: _isProcessing
                        ? null
                        : () {
                            context.go('/otp-verification');
                          },
                    isLoading: _isProcessing,
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  Center(
                    child: TextButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== CAPTCHA VERIFICATION SCREEN ====================

class CaptchaVerificationScreen extends ConsumerStatefulWidget {
  const CaptchaVerificationScreen();

  @override
  ConsumerState<CaptchaVerificationScreen> createState() =>
      _CaptchaVerificationScreenState();
}

class _CaptchaVerificationScreenState
    extends ConsumerState<CaptchaVerificationScreen> {
  bool _isProcessing = false;
  bool _captchaVerified = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Verify You\'re Human',
              subtitle: 'Complete the CAPTCHA to continue',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.security,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing24),
                    decoration: BoxDecoration(
                      color: AppTheme.grey100,
                      borderRadius: BorderRadius.circular(
                        UIConstants.radiusMedium,
                      ),
                      border: Border.all(color: AppTheme.grey300),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          const Text(
                            'reCAPTCHA',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: UIConstants.spacing16),
                          Checkbox(
                            value: _captchaVerified,
                            onChanged: (value) {
                              setState(() => _captchaVerified = value ?? false);
                            },
                          ),
                          const SizedBox(height: UIConstants.spacing8),
                          const Text(
                            'I\'m not a robot',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing32),
                  AuthActionButton(
                    label: 'Verify',
                    onPressed: !_captchaVerified
                        ? null
                        : () {
                            context.go('/login');
                          },
                    isLoading: _isProcessing,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
