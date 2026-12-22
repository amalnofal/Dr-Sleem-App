import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/policies/password_policy.dart';
import '../../domain/policies/phone_policy.dart';

abstract final class AuthValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? notEmpty(AppLocalizations t, String? value) {
    return (value?.trim().isEmpty ?? true) ? t.requiredField : null;
  }

  static String? phone(AppLocalizations t, String? value) {
    final text = value ?? '';
    if (text.trim().isEmpty) return t.requiredField;
    return PhonePolicy.isValid(text) ? null : t.errorInvalidPhone;
  }

  static String? email(AppLocalizations t, String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return t.requiredField;
    return _email.hasMatch(text) ? null : t.invalidEmail;
  }

  static String? password(AppLocalizations t, String? value) {
    return (value ?? '').isEmpty ? t.requiredField : null;
  }

  static String? newPassword(AppLocalizations t, String? value) {
    final text = value ?? '';
    if (text.isEmpty) return t.requiredField;
    return PasswordPolicy.isValid(text) ? null : t.passwordTooWeak;
  }
}
