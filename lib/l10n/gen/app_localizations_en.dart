// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Dr Sleem';

  @override
  String get brandTagline => 'Chemistry and physics, live and recorded';

  @override
  String get welcome => 'Welcome back';

  @override
  String get loginSubtitle => 'Log in to continue to your classes';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Full name';

  @override
  String get login => 'Log in';

  @override
  String get logout => 'Log out';

  @override
  String get createAccount => 'Create account';

  @override
  String get noAccountYet => 'Don\'t have an account? Sign up';

  @override
  String get haveAccount => 'Already have an account? Log in';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetPasswordHint =>
      'Enter your email and we will send you a link to reset your password.';

  @override
  String get resetLinkSent =>
      'If this email is registered, a reset link is on its way. Check your inbox and spam folder.';

  @override
  String passwordRuleLength(int count) {
    return 'At least $count characters';
  }

  @override
  String get passwordRuleLetter => 'Contains a letter';

  @override
  String get passwordRuleNumber => 'Contains a number';

  @override
  String get passwordTooWeak => 'Password does not meet the requirements';

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password';

  @override
  String get errorEmailInUse => 'This email is already registered';

  @override
  String get errorWeakPassword => 'Password is too weak';

  @override
  String get errorNetwork => 'No internet connection. Try again.';

  @override
  String get errorTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get errorUnknown => 'Something went wrong. Try again.';

  @override
  String get roleStudent => 'Student';

  @override
  String get roleTeacher => 'Teacher';

  @override
  String get liveNow => 'Live now';

  @override
  String get joinSession => 'Join session';

  @override
  String get switchLanguage => 'العربية';
}
