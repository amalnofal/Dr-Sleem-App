// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Dr Sleem';

  @override
  String get welcome => 'أهلًا بك من جديد';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get liveNow => 'بث مباشر الآن';

  @override
  String get joinSession => 'انضم للحصة';

  @override
  String get switchLanguage => 'English';
}
