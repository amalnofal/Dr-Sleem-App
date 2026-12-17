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
  String get brandTagline => 'حصصك ودروسك ومجموعاتك في مكان واحد';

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
  String get resetPasswordTitle => 'اختر كلمة مرور جديدة';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get savePassword => 'حفظ كلمة المرور';

  @override
  String get passwordChanged =>
      'تم تغيير كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String passwordRuleLength(int count) {
    return '$count أحرف على الأقل';
  }

  @override
  String get passwordRuleLowercase => 'تحتوي على حرف إنجليزي صغير (a-z)';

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
  String get errorWeakPassword => 'كلمة المرور لا تستوفي الشروط';

  @override
  String get errorInvalidResetLink =>
      'الرابط غير صالح أو انتهت صلاحيته. اطلب رابطًا جديدًا.';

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
  String get groups => 'المجموعات';

  @override
  String get createGroup => 'إنشاء مجموعة';

  @override
  String get joinGroup => 'الانضمام لمجموعة';

  @override
  String get groupNameLabel => 'اسم المجموعة';

  @override
  String get groupCodeLabel => 'كود المجموعة';

  @override
  String get groupCodeHint => 'اكتب الكود الذي أعطاك إياه المدرس';

  @override
  String get copyCode => 'نسخ الكود';

  @override
  String get codeCopied => 'تم نسخ الكود';

  @override
  String get groupCreated => 'تم إنشاء المجموعة';

  @override
  String get groupJoined => 'تم الانضمام للمجموعة';

  @override
  String get noGroupsTeacher =>
      'لا توجد مجموعات بعد. أنشئ أول مجموعة وشارك كودها مع طلابك.';

  @override
  String get noGroupsStudent =>
      'لم تنضم إلى أي مجموعة بعد. انضم بالكود الذي أعطاك إياه المدرس.';

  @override
  String get members => 'الأعضاء';

  @override
  String get noMembers => 'لم ينضم أي طالب بعد.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get create => 'إنشاء';

  @override
  String get join => 'انضمام';

  @override
  String get errorInvalidGroupCode =>
      'هذا الكود غير صحيح. تأكد منه وحاول مرة أخرى.';

  @override
  String get liveNow => 'بث مباشر الآن';

  @override
  String get joinSession => 'انضم للحصة';

  @override
  String get switchLanguage => 'English';
}
