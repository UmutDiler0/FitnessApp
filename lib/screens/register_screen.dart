import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/validators.dart';
import '../utils/responsive.dart';
import '../utils/localization_helper.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _authService = AuthService();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  PasswordStrength _passwordStrength = PasswordStrength.empty;
  Timer? _emailDebounce;
  Timer? _passwordDebounce;
  Timer? _confirmPasswordDebounce;

  @override
  void dispose() {
    _emailDebounce?.cancel();
    _passwordDebounce?.cancel();
    _confirmPasswordDebounce?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateEmail(String value) {
    _emailDebounce?.cancel();
    _emailDebounce = Timer(const Duration(milliseconds: 1200), () {
      setState(() {
        final result = Validators.validateEmail(value, context.l10n);
        _emailError = result.isValid ? null : result.errorMessage;
      });
    });
  }

  void _validatePassword(String value) {
    _passwordDebounce?.cancel();
    _passwordDebounce = Timer(const Duration(milliseconds: 1200), () {
      setState(() {
        final result = Validators.validatePassword(value, context.l10n);
        _passwordError = result.isValid ? null : result.errorMessage;
        _passwordStrength = Validators.getPasswordStrength(value);

        // Re-validate confirm password if it has content
        if (_confirmPasswordController.text.isNotEmpty) {
          _validateConfirmPassword(_confirmPasswordController.text);
        }
      });
    });
  }

  void _validateConfirmPassword(String value) {
    _confirmPasswordDebounce?.cancel();
    _confirmPasswordDebounce = Timer(const Duration(milliseconds: 1200), () {
      setState(() {
        final result = Validators.validatePasswordConfirmation(
          _passwordController.text,
          value,
          context.l10n,
        );
        _confirmPasswordError = result.isValid ? null : result.errorMessage;
      });
    });
  }

  Future<void> _handleRegister() async {
    // Validate all fields
    _validateEmail(_emailController.text);
    _validatePassword(_passwordController.text);
    _validateConfirmPassword(_confirmPasswordController.text);

    if (_emailError == null &&
        _passwordError == null &&
        _confirmPasswordError == null) {
      setState(() => _isLoading = true);

      final result = await _authService.register(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      setState(() => _isLoading = false);

      if (result['success'] == true) {
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Kayıt başarılı! Giriş yapabilirsiniz.'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate back to login
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pop(context);
          }
        });
      } else {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['error'] ?? 'Kayıt başarısız'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Color _getStrengthColor() {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return Colors.red;
      case PasswordStrength.medium:
        return Colors.orange;
      case PasswordStrength.strong:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getStrengthText() {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return context.l10n.t('password_weak');
      case PasswordStrength.medium:
        return context.l10n.t('password_medium');
      case PasswordStrength.strong:
        return context.l10n.t('password_strong');
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(responsive.basePadding),
              child: Form(
                key: _formKey,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: responsive.maxContentWidth,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo/Icon
                      Icon(
                        Icons.person_add_outlined,
                        size: responsive.iconSize(80),
                        color: isDark
                            ? AppTheme.mutedYellow
                            : AppTheme.primaryYellow,
                      ),
                      SizedBox(height: responsive.baseSpacing),

                      // Title
                      Text(
                        context.l10n.t('create_account'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: responsive.sp(32),
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 0.5),
                      Text(
                        context.l10n.t('register_subtitle'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: responsive.sp(16),
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 2),

                      // Email Field
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        onChanged: _validateEmail,
                        decoration: InputDecoration(
                          labelText: context.l10n.t('email'),
                          prefixIcon: const Icon(Icons.email_outlined),
                          errorText: _emailError,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing),

                      // Password Field
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        onChanged: _validatePassword,
                        decoration: InputDecoration(
                          labelText: context.l10n.t('password'),
                          prefixIcon: const Icon(Icons.lock_outlined),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          errorText: _passwordError,
                        ),
                      ),

                      // Password Strength Indicator
                      if (_passwordController.text.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(
                              top: responsive.baseSpacing * 0.5, left: 4.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: LinearProgressIndicator(
                                  value: _passwordStrength ==
                                          PasswordStrength.empty
                                      ? 0.0
                                      : _passwordStrength ==
                                              PasswordStrength.weak
                                          ? 0.33
                                          : _passwordStrength ==
                                                  PasswordStrength.medium
                                              ? 0.66
                                              : 1.0,
                                  backgroundColor: Colors.grey[300],
                                  color: _getStrengthColor(),
                                  minHeight: 4,
                                ),
                              ),
                              SizedBox(width: responsive.baseSpacing * 0.75),
                              Text(
                                _getStrengthText(),
                                style: TextStyle(
                                  fontSize: responsive.sp(12),
                                  color: _getStrengthColor(),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      SizedBox(height: responsive.baseSpacing),

                      // Confirm Password Field
                      TextField(
                        controller: _confirmPasswordController,
                        obscureText: _obscureConfirmPassword,
                        onChanged: _validateConfirmPassword,
                        decoration: InputDecoration(
                          labelText: context.l10n.t('confirm_password'),
                          prefixIcon: const Icon(Icons.lock_outlined),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                          ),
                          errorText: _confirmPasswordError,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 2),

                      // Register Button
                      SizedBox(
                        height: responsive.buttonHeight,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _handleRegister,
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Text(
                                  context.l10n.t('register'),
                                  style: TextStyle(fontSize: responsive.sp(16)),
                                ),
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 1.5),

                      // Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            context.l10n.t('already_have_account'),
                            style: TextStyle(
                              fontSize: responsive.sp(14),
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              context.l10n.t('login'),
                              style: TextStyle(fontSize: responsive.sp(14)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
