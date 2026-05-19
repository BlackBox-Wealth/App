import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/core/utils/validator.dart';
import 'package:WealthVault/features/auth/presentation/providers/auth_provider.dart';
import 'package:WealthVault/features/auth/domain/entities/user.dart' show ProfileUpdateRequest;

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

// ==================== REGISTER SCREEN ====================

/// Registration Screen — calls POST /auth/register then POST /auth/send-phone-otp
// Registration flow steps
enum _RegStep { details, emailOtp, phoneOtp }

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen();

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailOtpController = TextEditingController();
  final _phoneOtpController = TextEditingController();

  _RegStep _step = _RegStep.details;
  bool _isProcessing = false;
  bool _captchaVerified = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _emailOtpController.dispose();
    _phoneOtpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: _stepTitle,
              subtitle: _stepSubtitle,
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: Icon(_stepIcon, size: 40, color: AppTheme.primaryColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_step == _RegStep.details) ..._detailsFields,
                    if (_step == _RegStep.emailOtp) ..._emailOtpFields,
                    if (_step == _RegStep.phoneOtp) ..._phoneOtpFields,
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: _buttonLabel,
                      onPressed: _isProcessing ? null : _handleStep,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Already have an account? Sign In'),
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

  String get _stepTitle => switch (_step) {
    _RegStep.details  => 'Create Account',
    _RegStep.emailOtp => 'Verify Email',
    _RegStep.phoneOtp => 'Verify Phone',
  };

  String get _stepSubtitle => switch (_step) {
    _RegStep.details  => 'Sign up to start managing your wealth',
    _RegStep.emailOtp => 'Enter the OTP sent to ${_emailController.text}',
    _RegStep.phoneOtp => 'Enter the OTP sent to ${_phoneController.text}',
  };

  IconData get _stepIcon => switch (_step) {
    _RegStep.details  => Icons.person_add,
    _RegStep.emailOtp => Icons.email_outlined,
    _RegStep.phoneOtp => Icons.phone_enabled,
  };

  String get _buttonLabel => switch (_step) {
    _RegStep.details  => 'Create Account',
    _RegStep.emailOtp => 'Verify Email OTP',
    _RegStep.phoneOtp => 'Complete Registration',
  };

  List<Widget> get _detailsFields => [
    AuthFormField(
      label: 'Full Name',
      controller: _fullNameController,
      hintText: 'Enter your full name',
      prefixIcon: Icons.person_outline,
      validator: (v) => (v?.trim().isEmpty ?? true) ? 'Full name is required' : null,
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    AuthFormField(
      label: 'Email',
      controller: _emailController,
      hintText: 'user@example.com',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: (v) => Validator.validateEmail(v),
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    AuthFormField(
      label: 'Phone Number',
      controller: _phoneController,
      hintText: '9876543210',
      prefixIcon: Icons.phone_enabled,
      keyboardType: TextInputType.phone,
      validator: (v) => Validator.validatePhone(v),
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    AuthFormField(
      label: 'Password',
      controller: _passwordController,
      hintText: 'Min 8 characters',
      prefixIcon: Icons.lock_outline,
      obscureText: true,
      validator: (v) {
        if (v == null || v.length < 8) return 'Password must be at least 8 characters';
        return null;
      },
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey300),
      ),
      child: Row(
        children: [
          Checkbox(
            value: _captchaVerified,
            onChanged: (v) => setState(() => _captchaVerified = v ?? false),
          ),
          const SizedBox(width: UIConstants.spacing8),
          const Text("I'm not a robot"),
        ],
      ),
    ),
  ];

  List<Widget> get _emailOtpFields => [
    AuthFormField(
      label: 'Email OTP',
      controller: _emailOtpController,
      hintText: '000000',
      keyboardType: TextInputType.number,
      maxLength: 6,
      validator: (v) => Validator.validateOtp(v),
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    OtpTimerWidget(
      initialSeconds: 60,
      onResend: () => ref.read(authProvider.notifier)
          .sendEmailOtp(email: _emailController.text.trim()),
    ),
  ];

  List<Widget> get _phoneOtpFields => [
    AuthFormField(
      label: 'Phone OTP',
      controller: _phoneOtpController,
      hintText: '000000',
      keyboardType: TextInputType.number,
      maxLength: 6,
      validator: (v) => Validator.validateOtp(v),
      isRequired: true,
    ),
    const SizedBox(height: UIConstants.spacing20),
    OtpTimerWidget(
      initialSeconds: 60,
      onResend: () => ref.read(authProvider.notifier)
          .sendPhoneOtpForRegistration(phone: _phoneController.text.trim()),
    ),
  ];

  Future<void> _handleStep() async {
    if (!_formKey.currentState!.validate()) return;
    if (_step == _RegStep.details && !_captchaVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete the CAPTCHA')),
      );
      return;
    }

    setState(() => _isProcessing = true);
    final notifier = ref.read(authProvider.notifier);

    try {
      switch (_step) {
        case _RegStep.details:
          // POST /auth/register — sends email OTP
          final result = await notifier.register(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            fullName: _fullNameController.text.trim(),
            phone: _phoneController.text.trim(),
            captchaToken: 'captcha_verified',
          );
          if (!mounted) return;
          result.fold(
            (f) => _showError(f.message),
            (_) => setState(() => _step = _RegStep.emailOtp),
          );

        case _RegStep.emailOtp:
          // POST /auth/register/verify-email-otp
          final result = await notifier.verifyEmailOtp(
            email: _emailController.text.trim(),
            otp: _emailOtpController.text.trim(),
          );
          if (!mounted) return;
          await result.fold(
            (f) async => _showError(f.message),
            (_) async {
              // POST /auth/register/send-phone-otp
              await notifier.sendPhoneOtpForRegistration(
                phone: _phoneController.text.trim(),
              );
              if (mounted) setState(() => _step = _RegStep.phoneOtp);
            },
          );

        case _RegStep.phoneOtp:
          // POST /auth/register/complete
          final result = await notifier.completeRegistration(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            fullName: _fullNameController.text.trim(),
            phone: _phoneController.text.trim(),
            emailOtp: _emailOtpController.text.trim(),
            phoneOtp: _phoneOtpController.text.trim(),
            captchaToken: 'captcha_verified',
          );
          if (!mounted) return;
          result.fold(
            (f) => _showError(f.message),
            (_) => context.go('/mpin-setup'),
          );
      }
    } catch (e) {
      if (mounted) _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppTheme.dangerColor),
    );
  }
}

// ==================== SCREENSHOT ====================

/// Splash Screen - App Entry Point
class SplashScreen extends ConsumerWidget {
  const SplashScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future.delayed(const Duration(seconds: 2), () async {
      if (!context.mounted) return;
      final sessionManager = ref.read(sessionManagerProvider);
      final biometricService = ref.read(biometricServiceProvider);
      final isValid = await sessionManager.isSessionValid();
      if (!context.mounted) return;
      if (isValid && biometricService.isEnabled()) {
        context.go('/biometric-login');
      } else {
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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isProcessing = false;
  bool _captchaVerified = false;

  @override
  void dispose() {
    _emailController.dispose();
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
                      label: 'Email',
                      controller: _emailController,
                      hintText: 'user@example.com',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => Validator.validateEmail(v),
                      isRequired: true,
                    ),
                    const SizedBox(height: UIConstants.spacing20),
                    AuthFormField(
                      label: 'Password',
                      controller: _passwordController,
                      hintText: 'Enter your password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      validator: (v) =>
                          (v?.isEmpty ?? true) ? 'Password is required' : null,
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
                    const SizedBox(height: UIConstants.spacing16),
                    Container(
                      padding: const EdgeInsets.all(UIConstants.spacing16),
                      decoration: BoxDecoration(
                        color: AppTheme.grey100,
                        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                        border: Border.all(color: AppTheme.grey300),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: _captchaVerified,
                            onChanged: (v) =>
                                setState(() => _captchaVerified = v ?? false),
                          ),
                          const SizedBox(width: UIConstants.spacing8),
                          const Text("I'm not a robot"),
                        ],
                      ),
                    ),
                    const SizedBox(height: UIConstants.spacing24),
                    AuthActionButton(
                      label: 'Sign In',
                      onPressed: _captchaVerified ? _handleLogin : null,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: GestureDetector(
                        onTap: () => context.go('/register'),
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
      // POST /auth/login
      final result = await ref.read(authProvider.notifier).login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        captchaToken: 'captcha_verified',
      );

      if (!mounted) return;

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(failure.message),
              backgroundColor: AppTheme.dangerColor,
            ),
          );
          setState(() => _isProcessing = false);
        },
        (_) => context.go('/mpin-setup'),
      );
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
      final biometricService = ref.read(biometricServiceProvider);
      final available = await biometricService.isAvailable();

      if (!available) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Biometrics not available on this device')),
          );
          setState(() => _isProcessing = false);
        }
        return;
      }

      final authenticated = await biometricService.authenticate(
        reason: 'Verify your identity to enable biometric login',
      );

      if (!authenticated) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Biometric verification failed')),
          );
          setState(() => _isProcessing = false);
        }
        return;
      }

      await biometricService.setEnabled(true);

      // Bind SIM at end of auth setup flow
      final simBinding = ref.read(simBindingServiceProvider);
      await simBinding.bindSim();

      if (mounted) {
        final sessionManager = ref.read(sessionManagerProvider);
        await sessionManager.saveSession(
          userId: 'user_001',
          token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
        );
        if (mounted) context.go('/home');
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
    final sessionManager = ref.read(sessionManagerProvider);
    sessionManager.saveSession(
      userId: 'user_001',
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );

    // Bind SIM even when biometric is skipped
    ref.read(simBindingServiceProvider).bindSim();

    context.go('/home');
  }
}

// ==================== BIOMETRIC LOGIN SCREEN ====================

class BiometricLoginScreen extends ConsumerStatefulWidget {
  const BiometricLoginScreen();

  @override
  ConsumerState<BiometricLoginScreen> createState() => _BiometricLoginScreenState();
}

class _BiometricLoginScreenState extends ConsumerState<BiometricLoginScreen> {
  bool _isAuthenticating = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    setState(() {
      _isAuthenticating = true;
      _errorMessage = null;
    });

    final biometricService = ref.read(biometricServiceProvider);
    final authenticated = await biometricService.authenticate();

    if (!mounted) return;

    if (authenticated) {
      context.go('/home');
    } else {
      setState(() {
        _isAuthenticating = false;
        _errorMessage = 'Biometric authentication failed. Try again or use password.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.spacing24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isAuthenticating ? Icons.fingerprint : Icons.fingerprint,
                  size: 60,
                  color: _isAuthenticating
                      ? AppTheme.primaryColor
                      : AppTheme.grey400,
                ),
              ),
              const SizedBox(height: UIConstants.spacing32),
              Text(
                'Welcome Back',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: UIConstants.spacing8),
              Text(
                _isAuthenticating
                    ? 'Verifying your identity...'
                    : 'Tap the button to authenticate',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: UIConstants.spacing16),
                Text(
                  _errorMessage!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.dangerColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: UIConstants.spacing40),
              if (_isAuthenticating)
                const CircularProgressIndicator()
              else
                AuthActionButton(
                  label: 'Authenticate',
                  onPressed: _authenticate,
                ),
              const SizedBox(height: UIConstants.spacing16),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Use Password Instead'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== FORGOT PASSWORD SCREEN ====================

// Password reset steps
enum _ResetStep { email, otp, newPassword }

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen();

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  _ResetStep _step = _ResetStep.email;
  bool _isProcessing = false;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: _step == _ResetStep.email ? 'Reset Password' : _step == _ResetStep.otp ? 'Enter OTP' : 'New Password',
              subtitle: _step == _ResetStep.email
                  ? 'Enter your email to receive a reset OTP'
                  : _step == _ResetStep.otp
                      ? 'Enter the OTP sent to ${_emailController.text}'
                      : 'Set your new password',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(Icons.lock_reset, size: 40, color: AppTheme.primaryColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(UIConstants.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_step == _ResetStep.email)
                      AuthFormField(
                        label: 'Email',
                        controller: _emailController,
                        hintText: 'user@example.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => Validator.validateEmail(v),
                        isRequired: true,
                      ),
                    if (_step == _ResetStep.otp) ...[
                      AuthFormField(
                        label: 'OTP',
                        controller: _otpController,
                        hintText: '000000',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        validator: (v) => Validator.validateOtp(v),
                        isRequired: true,
                      ),
                      const SizedBox(height: UIConstants.spacing16),
                      OtpTimerWidget(
                        initialSeconds: 60,
                        onResend: () => ref.read(authProvider.notifier)
                            .requestPasswordReset(email: _emailController.text.trim()),
                      ),
                    ],
                    if (_step == _ResetStep.newPassword)
                      AuthFormField(
                        label: 'New Password',
                        controller: _newPasswordController,
                        hintText: 'Min 8 characters',
                        prefixIcon: Icons.lock_outline,
                        obscureText: true,
                        validator: (v) {
                          if (v == null || v.length < 8) return 'Password must be at least 8 characters';
                          return null;
                        },
                        isRequired: true,
                      ),
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: _step == _ResetStep.email
                          ? 'Send OTP'
                          : _step == _ResetStep.otp
                              ? 'Verify OTP'
                              : 'Reset Password',
                      onPressed: _isProcessing ? null : _handleStep,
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

  Future<void> _handleStep() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    final notifier = ref.read(authProvider.notifier);

    try {
      switch (_step) {
        case _ResetStep.email:
          // POST /auth/request-password-reset
          final result = await notifier.requestPasswordReset(
            email: _emailController.text.trim(),
          );
          if (!mounted) return;
          result.fold(
            (f) => _showError(f.message),
            (_) => setState(() => _step = _ResetStep.otp),
          );

        case _ResetStep.otp:
          // Advance to new password step (OTP verified at reset-password call)
          setState(() => _step = _ResetStep.newPassword);

        case _ResetStep.newPassword:
          // POST /auth/reset-password
          final result = await notifier.resetPassword(
            email: _emailController.text.trim(),
            otp: _otpController.text.trim(),
            newPassword: _newPasswordController.text,
          );
          if (!mounted) return;
          result.fold(
            (f) => _showError(f.message),
            (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password reset successfully')),
              );
              context.go('/login');
            },
          );
      }
    } catch (e) {
      if (mounted) _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppTheme.dangerColor),
    );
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

// ==================== PHONE VERIFICATION SCREEN ====================

/// Phone Verification Screen — POST /auth/send-phone-otp + POST /auth/verify-phone
/// Used from Security Center to bind/re-verify the user's phone (SIM binding).
class PhoneVerificationScreen extends ConsumerStatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  ConsumerState<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState
    extends ConsumerState<PhoneVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  bool _otpSent = false;
  bool _isProcessing = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: _otpSent ? 'Verify Phone' : 'Phone Verification',
              subtitle: _otpSent
                  ? 'Enter the OTP sent to ${_phoneController.text}'
                  : 'Verify your phone number for SIM binding',
              illustration: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(UIConstants.radiusXL),
                ),
                child: const Icon(
                  Icons.phone_android,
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
                      validator: (v) => Validator.validatePhone(v),
                      isRequired: true,
                    ),
                    if (_otpSent) ...[
                      const SizedBox(height: UIConstants.spacing20),
                      AuthFormField(
                        label: 'OTP',
                        controller: _otpController,
                        hintText: '000000',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        validator: (v) => Validator.validateOtp(v),
                        isRequired: true,
                      ),
                      const SizedBox(height: UIConstants.spacing16),
                      OtpTimerWidget(
                        initialSeconds: 60,
                        onResend: () => _sendOtp(),
                      ),
                    ],
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: _otpSent ? 'Verify Phone' : 'Send OTP',
                      onPressed: _isProcessing ? null : _handleStep,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () => context.pop(),
                        child: const Text('Cancel'),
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

  Future<void> _sendOtp() async {
    final result = await ref.read(authProvider.notifier).sendPhoneOtp(
      phone: _phoneController.text.trim(),
    );
    if (!mounted) return;
    result.fold(
      (f) => _showError(f.message),
      (_) => setState(() => _otpSent = true),
    );
  }

  Future<void> _handleStep() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    try {
      if (!_otpSent) {
        // POST /auth/send-phone-otp
        await _sendOtp();
      } else {
        // POST /auth/verify-phone
        final result = await ref.read(authProvider.notifier).verifyPhone(
          phone: _phoneController.text.trim(),
          otp: _otpController.text.trim(),
        );
        if (!mounted) return;
        result.fold(
          (f) => _showError(f.message),
          (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Phone verified successfully')),
            );
            context.pop();
          },
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppTheme.dangerColor),
    );
  }
}

// ==================== STEP-UP OTP SCREEN ====================

/// Step-Up OTP Screen — POST /auth/send-otp + POST /auth/verify-otp
/// Used for high-risk transaction verification. Accepts an optional [onVerified]
/// callback so callers can continue their flow after successful verification.
class StepUpOtpScreen extends ConsumerStatefulWidget {
  /// Called with `true` on successful verification, `false` on cancel.
  final void Function(bool verified)? onVerified;

  const StepUpOtpScreen({super.key, this.onVerified});

  @override
  ConsumerState<StepUpOtpScreen> createState() => _StepUpOtpScreenState();
}

class _StepUpOtpScreenState extends ConsumerState<StepUpOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  bool _otpSent = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    // Auto-send OTP when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) => _sendOtp());
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    setState(() => _isProcessing = true);
    // POST /auth/send-otp
    final result = await ref.read(authProvider.notifier).sendOtp();
    if (!mounted) return;
    result.fold(
      (f) {
        _showError(f.message);
        setState(() => _isProcessing = false);
      },
      (_) => setState(() {
        _otpSent = true;
        _isProcessing = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthScreenHeader(
              title: 'Security Verification',
              subtitle: 'Enter the OTP sent to your registered contact to continue',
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!_otpSent && _isProcessing)
                      const Center(child: CircularProgressIndicator())
                    else ...[
                      AuthFormField(
                        label: 'OTP',
                        controller: _otpController,
                        hintText: '000000',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        validator: (v) => Validator.validateOtp(v),
                        isRequired: true,
                      ),
                      const SizedBox(height: UIConstants.spacing16),
                      OtpTimerWidget(
                        initialSeconds: 60,
                        onResend: () => _sendOtp(),
                      ),
                    ],
                    const SizedBox(height: UIConstants.spacing32),
                    AuthActionButton(
                      label: 'Verify',
                      onPressed: (_isProcessing || !_otpSent) ? null : _handleVerify,
                      isLoading: _isProcessing,
                    ),
                    const SizedBox(height: UIConstants.spacing16),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          widget.onVerified?.call(false);
                          context.pop();
                        },
                        child: const Text('Cancel'),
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

  Future<void> _handleVerify() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    // POST /auth/verify-otp
    final result = await ref.read(authProvider.notifier).verifyOtp(
      otp: _otpController.text.trim(),
    );
    if (!mounted) return;
    setState(() => _isProcessing = false);
    result.fold(
      (f) => _showError(f.message),
      (_) {
        widget.onVerified?.call(true);
        context.pop();
      },
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppTheme.dangerColor),
    );
  }
}

// ==================== RECOVERY INFO SCREEN ====================

/// Recovery Info Screen — PUT /auth/recovery-info/send-otp → POST /auth/recovery-info/verify-and-update
/// Accessible from Security Center. Lets the user update their recovery email and phone.
enum _RecoveryStep { form, otp }

class RecoveryInfoScreen extends ConsumerStatefulWidget {
  const RecoveryInfoScreen({super.key});

  @override
  ConsumerState<RecoveryInfoScreen> createState() => _RecoveryInfoScreenState();
}

class _RecoveryInfoScreenState extends ConsumerState<RecoveryInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _recoveryEmailController = TextEditingController();
  final _recoveryPhoneController = TextEditingController();
  final _emailOtpController = TextEditingController();
  final _phoneOtpController = TextEditingController();
  _RecoveryStep _step = _RecoveryStep.form;
  bool _isProcessing = false;

  @override
  void dispose() {
    _recoveryEmailController.dispose();
    _recoveryPhoneController.dispose();
    _emailOtpController.dispose();
    _phoneOtpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recovery Information')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_step == _RecoveryStep.form) ..._formFields,
              if (_step == _RecoveryStep.otp) ..._otpFields,
              const SizedBox(height: UIConstants.spacing32),
              AuthActionButton(
                label: _step == _RecoveryStep.form ? 'Send Verification OTPs' : 'Confirm & Update',
                onPressed: _isProcessing ? null : _handleStep,
                isLoading: _isProcessing,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> get _formFields => [
    _sectionHeader('Recovery Email'),
    const SizedBox(height: UIConstants.spacing8),
    AuthFormField(
      label: 'Recovery Email',
      controller: _recoveryEmailController,
      hintText: 'backup@example.com',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: (v) {
        if (v == null || v.isEmpty) return null; // optional
        return Validator.validateEmail(v);
      },
    ),
    const SizedBox(height: UIConstants.spacing24),
    _sectionHeader('Recovery Phone'),
    const SizedBox(height: UIConstants.spacing8),
    AuthFormField(
      label: 'Recovery Phone',
      controller: _recoveryPhoneController,
      hintText: '9876543210',
      prefixIcon: Icons.phone_outlined,
      keyboardType: TextInputType.phone,
      validator: (v) {
        if (v == null || v.isEmpty) return null; // optional
        return Validator.validatePhone(v);
      },
    ),
    const SizedBox(height: UIConstants.spacing16),
    Container(
      padding: const EdgeInsets.all(UIConstants.spacing12),
      decoration: BoxDecoration(
        color: AppTheme.infoColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.infoColor),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: AppTheme.infoColor, size: 18),
          const SizedBox(width: UIConstants.spacing8),
          Expanded(
            child: Text(
              'OTPs will be sent to both contacts for verification.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.infoColor,
              ),
            ),
          ),
        ],
      ),
    ),
  ];

  List<Widget> get _otpFields => [
    _sectionHeader('Verify Recovery Email'),
    const SizedBox(height: UIConstants.spacing8),
    AuthFormField(
      label: 'Email OTP',
      controller: _emailOtpController,
      hintText: '000000',
      keyboardType: TextInputType.number,
      maxLength: 6,
      validator: (v) {
        if (_recoveryEmailController.text.isEmpty) return null;
        return Validator.validateOtp(v);
      },
    ),
    const SizedBox(height: UIConstants.spacing24),
    _sectionHeader('Verify Recovery Phone'),
    const SizedBox(height: UIConstants.spacing8),
    AuthFormField(
      label: 'Phone OTP',
      controller: _phoneOtpController,
      hintText: '000000',
      keyboardType: TextInputType.number,
      maxLength: 6,
      validator: (v) {
        if (_recoveryPhoneController.text.isEmpty) return null;
        return Validator.validateOtp(v);
      },
    ),
    const SizedBox(height: UIConstants.spacing16),
    OtpTimerWidget(
      initialSeconds: 60,
      onResend: () => _sendRecoveryOtps(),
    ),
  ];

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
  );

  Future<void> _sendRecoveryOtps() async {
    // POST /auth/recovery-info/send-otp
    final result = await ref.read(authProvider.notifier).sendRecoveryOtp(
      ProfileUpdateRequest(
        recoveryEmail: _recoveryEmailController.text.trim().isEmpty
            ? null
            : _recoveryEmailController.text.trim(),
        recoveryPhone: _recoveryPhoneController.text.trim().isEmpty
            ? null
            : _recoveryPhoneController.text.trim(),
      ),
    );
    if (!mounted) return;
    result.fold(
      (f) => _showError(f.message),
      (_) => setState(() => _step = _RecoveryStep.otp),
    );
  }

  Future<void> _handleStep() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    try {
      if (_step == _RecoveryStep.form) {
        await _sendRecoveryOtps();
      } else {
        // POST /auth/recovery-info/verify-and-update
        final result = await ref
            .read(authProvider.notifier)
            .verifyAndUpdateRecoveryInfo(
              recoveryEmail: _recoveryEmailController.text.trim().isEmpty
                  ? null
                  : _recoveryEmailController.text.trim(),
              recoveryPhone: _recoveryPhoneController.text.trim().isEmpty
                  ? null
                  : _recoveryPhoneController.text.trim(),
              emailOtp: _emailOtpController.text.trim().isEmpty
                  ? null
                  : _emailOtpController.text.trim(),
              phoneOtp: _phoneOtpController.text.trim().isEmpty
                  ? null
                  : _phoneOtpController.text.trim(),
            );
        if (!mounted) return;
        result.fold(
          (f) => _showError(f.message),
          (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Recovery info updated successfully')),
            );
            context.pop();
          },
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppTheme.dangerColor),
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
