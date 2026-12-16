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
  String get brandTagline => 'كيمياء وفيزياء، بث مباشر ودروس مسجلة';

  @override
  String get welcome => 'أهلًا بك من جديد';

  @override
  String get loginSubtitle => 'سجّل الدخول لتتابع حصصك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get fullName => 'الاسم بالكامل';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get noAccountYet => 'ليس لديك حساب؟ سجّل الآن';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get sendResetLink => 'إرسال رابط الاستعادة';

  @override
  String get resetPasswordHint =>
      'اكتب بريدك الإلكتروني وسنرسل لك رابطًا لاستعادة كلمة المرور.';

  @override
  String get resetLinkSent =>
      'إذا كان هذا البريد مسجّلًا، فقد أرسلنا إليه رابط الاستعادة. تحقق من صندوق الوارد والرسائل غير المرغوبة.';

  @override
  String passwordRuleLength(int count) {
    return '$count أحرف على الأقل';
  }

  @override
  String get passwordRuleLetter => 'تحتوي على حرف';

  @override
  String get passwordRuleNumber => 'تحتوي على رقم';

  @override
  String get passwordTooWeak => 'كلمة المرور لا تستوفي الشروط';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get errorEmailInUse => 'هذا البريد الإلكتروني مسجّل بالفعل';

  @override
  String get errorWeakPassword => 'كلمة المرور ضعيفة جدًا';

  @override
  String get errorNetwork => 'لا يوجد اتصال بالإنترنت. حاول مرة أخرى.';

  @override
  String get errorTooManyRequests => 'محاولات كثيرة. حاول لاحقًا.';

  @override
  String get errorUnknown => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get roleStudent => 'طالب';

  @override
  String get roleTeacher => 'مدرس';

  @override
  String get liveNow => 'بث مباشر الآن';

  @override
  String get joinSession => 'انضم للحصة';

  @override
  String get switchLanguage => 'English';
}
