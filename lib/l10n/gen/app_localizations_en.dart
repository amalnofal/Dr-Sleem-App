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
  String get groupNameLabel => 'Group name';

  @override
  String get groupCreated => 'Group created';

  @override
  String get groupJoined => 'You joined the group';

  @override
  String get noGroupsTeacher => 'No groups yet. Create a group for each grade.';

  @override
  String get members => 'Members';

  @override
  String get noMembers => 'No students yet.';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get liveNow => 'Live now';

  @override
  String get joinSession => 'Join session';

  @override
  String get chooseGradeTitle => 'Choose your grade';

  @override
  String get chooseGradeHint =>
      'Pick your grade to send a join request to your teacher.';

  @override
  String get noGradesYet =>
      'Your teacher hasn\'t added any grades yet. Try again later.';

  @override
  String get sendRequest => 'Send request';

  @override
  String get sendRequestMessage =>
      'Your request will be sent to the teacher for approval.';

  @override
  String get statusPending => 'Waiting for approval';

  @override
  String get statusRemoved => 'Access stopped. Contact your teacher.';

  @override
  String get joinRequests => 'Join requests';

  @override
  String get noRequests => 'No new requests.';

  @override
  String get approve => 'Approve';

  @override
  String get reject => 'Reject';

  @override
  String get suspend => 'Suspend';

  @override
  String get restore => 'Restore';

  @override
  String get suspendedMembers => 'Suspended';

  @override
  String get suspendTitle => 'Suspend this student?';

  @override
  String get suspendMessage =>
      'They won\'t be able to access the class until you restore them.';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get lastNameHint => 'Example: Mohamed Ali';

  @override
  String get phone => 'Mobile number';

  @override
  String get errorInvalidPhone =>
      'Enter a valid Egyptian mobile number (11 digits)';

  @override
  String get switchLanguage => 'العربية';
}
