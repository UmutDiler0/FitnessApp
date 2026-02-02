import '../l10n/app_localizations.dart';

class ValidationResult {
  final bool isValid;
  final String? errorMessage;

  ValidationResult({required this.isValid, this.errorMessage});
}

class Validators {
  // Email validation - must end with @gmail.com
  static ValidationResult validateEmail(String email, AppLocalizations l10n) {
    if (email.isEmpty) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('email_required'),
      );
    }

    // Check if email ends with @gmail.com
    if (!email.endsWith('@gmail.com')) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('email_must_end_gmail'),
      );
    }

    // Basic email format check
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    if (!emailRegex.hasMatch(email)) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('invalid_email'),
      );
    }

    return ValidationResult(isValid: true);
  }

  // Password validation - minimum length and strength rules
  static ValidationResult validatePassword(
      String password, AppLocalizations l10n) {
    if (password.isEmpty) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('password_required'),
      );
    }

    if (password.length < 8) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('password_min_length'),
      );
    }

    // Check for at least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('password_need_uppercase'),
      );
    }

    // Check for at least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('password_need_lowercase'),
      );
    }

    // Check for at least one number
    if (!password.contains(RegExp(r'[0-9]'))) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('password_need_number'),
      );
    }

    return ValidationResult(isValid: true);
  }

  // Password confirmation validation
  static ValidationResult validatePasswordConfirmation(
      String password, String confirmPassword, AppLocalizations l10n) {
    if (confirmPassword.isEmpty) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('confirm_password_required'),
      );
    }

    if (password != confirmPassword) {
      return ValidationResult(
        isValid: false,
        errorMessage: l10n.t('passwords_not_match'),
      );
    }

    return ValidationResult(isValid: true);
  }

  // Get password strength (for visual feedback)
  static PasswordStrength getPasswordStrength(String password) {
    if (password.isEmpty) {
      return PasswordStrength.empty;
    }

    int strength = 0;

    // Length check
    if (password.length >= 8) strength++;
    if (password.length >= 12) strength++;

    // Character variety checks
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[a-z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;

    if (strength <= 2) {
      return PasswordStrength.weak;
    } else if (strength <= 4) {
      return PasswordStrength.medium;
    } else {
      return PasswordStrength.strong;
    }
  }
}

enum PasswordStrength {
  empty,
  weak,
  medium,
  strong,
}
