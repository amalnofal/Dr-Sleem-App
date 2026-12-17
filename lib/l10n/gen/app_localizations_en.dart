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
  String get brandTagline => 'Your classes, lessons and groups in one place';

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
  String get resetPasswordTitle => 'Set a new password';

  @override
  String get newPassword => 'New password';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordChanged =>
      'Password changed. Log in with your new password.';

  @override
  String passwordRuleLength(int count) {
    return 'At least $count characters';
  }

  @override
  String get passwordRuleLowercase => 'Contains a lowercase letter (a-z)';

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
  String get errorWeakPassword => 'Password does not meet the requirements';

  @override
  String get errorInvalidResetLink =>
      'This link is invalid or has expired. Request a new one.';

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
  String get groups => 'Groups';

  @override
  String get createGroup => 'Create group';

  @override
  String get joinGroup => 'Join group';

  @override
  String get groupNameLabel => 'Group name';

  @override
  String get groupCodeLabel => 'Group code';

  @override
  String get groupCodeHint => 'Enter the code from your teacher';

  @override
  String get copyCode => 'Copy code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get groupCreated => 'Group created';

  @override
  String get groupJoined => 'You joined the group';

  @override
  String get noGroupsTeacher =>
      'No groups yet. Create your first group and share its code with your students.';

  @override
  String get noGroupsStudent =>
      'You are not in any group yet. Join one with the code from your teacher.';

  @override
  String get members => 'Members';

  @override
  String get noMembers => 'No students have joined yet.';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get join => 'Join';

  @override
  String get errorInvalidGroupCode =>
      'This code is not valid. Check it and try again.';

  @override
  String get liveNow => 'Live now';

  @override
  String get joinSession => 'Join session';

  @override
  String get switchLanguage => 'العربية';
}
