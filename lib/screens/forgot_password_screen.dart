import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/validators.dart';
import '../utils/responsive.dart';
import '../utils/localization_helper.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  String? _emailError;
  bool _isSubmitted = false;
  Timer? _emailDebounce;

  @override
  void dispose() {
    _emailDebounce?.cancel();
    _emailController.dispose();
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

  void _handleResetPassword() {
    _validateEmail(_emailController.text);

    if (_emailError == null) {
      setState(() {
        _isSubmitted = true;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset link sent! (UI Only)'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back to login after delay
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.pop(context);
        }
      });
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
                      // Icon
                      Icon(
                        Icons.lock_reset_outlined,
                        size: responsive.iconSize(80),
                        color: isDark
                            ? AppTheme.mutedYellow
                            : AppTheme.primaryYellow,
                      ),
                      SizedBox(height: responsive.baseSpacing),

                      // Title
                      Text(
                        context.l10n.t('forgot_password_title'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: responsive.sp(32),
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 0.5),
                      Text(
                        context.l10n.t('forgot_password_subtitle'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: responsive.sp(16),
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      SizedBox(height: responsive.baseSpacing * 2),

                      if (!_isSubmitted) ...[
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
                        SizedBox(height: responsive.baseSpacing * 1.5),

                        // Reset Button
                        SizedBox(
                          height: responsive.buttonHeight,
                          child: ElevatedButton(
                            onPressed: _handleResetPassword,
                            child: Text(
                              context.l10n.t('reset_password'),
                              style: TextStyle(fontSize: responsive.sp(16)),
                            ),
                          ),
                        ),
                      ] else ...[
                        // Success Message
                        Container(
                          padding: EdgeInsets.all(responsive.basePadding),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(
                                responsive.borderRadius(20)),
                            border: Border.all(
                              color: Colors.green,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                size: responsive.iconSize(60),
                                color: Colors.green,
                              ),
                              SizedBox(height: responsive.baseSpacing),
                              Text(
                                context.l10n.t('check_email'),
                                style: TextStyle(
                                  fontSize: responsive.sp(20),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              SizedBox(height: responsive.baseSpacing * 0.5),
                              Text(
                                '${context.l10n.t('reset_link_sent')}\n${_emailController.text}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: responsive.sp(14),
                                  color:
                                      isDark ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      SizedBox(height: responsive.baseSpacing * 1.5),

                      // Back to Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            context.l10n.t('remember_password'),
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
