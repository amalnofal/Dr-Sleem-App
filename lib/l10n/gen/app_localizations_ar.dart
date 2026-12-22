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
  String get groupNameLabel => 'اسم المجموعة';

  @override
  String get groupCreated => 'تم إنشاء المجموعة';

  @override
  String get groupJoined => 'تم الانضمام للمجموعة';

  @override
  String get noGroupsTeacher =>
      'لا توجد مجموعات بعد. أنشئ مجموعة لكل صف دراسي.';

  @override
  String get members => 'الأعضاء';

  @override
  String get noMembers => 'لا يوجد طلاب بعد.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get create => 'إنشاء';

  @override
  String get liveNow => 'بث مباشر الآن';

  @override
  String get joinSession => 'انضم للحصة';

  @override
  String get chooseGradeTitle => 'اختر صفك الدراسي';

  @override
  String get chooseGradeHint => 'اختر صفك لإرسال طلب الانضمام إلى المدرس.';

  @override
  String get noGradesYet => 'لم يضف المدرس أي صف بعد. حاول لاحقًا.';

  @override
  String get sendRequest => 'إرسال الطلب';

  @override
  String get sendRequestMessage => 'سيصل طلبك إلى المدرس للموافقة عليه.';

  @override
  String get statusPending => 'في انتظار الموافقة';

  @override
  String get statusRemoved => 'تم إيقاف دخولك. تواصل مع المدرس.';

  @override
  String get joinRequests => 'طلبات الانضمام';

  @override
  String get noRequests => 'لا توجد طلبات جديدة.';

  @override
  String get approve => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String get suspend => 'إيقاف';

  @override
  String get restore => 'استرجاع';

  @override
  String get suspendedMembers => 'الموقوفون';

  @override
  String get suspendTitle => 'إيقاف هذا الطالب؟';

  @override
  String get suspendMessage => 'لن يستطيع دخول الصف حتى تسترجعه.';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'الاسم الأخير';

  @override
  String get lastNameHint => 'مثال: محمد علي';

  @override
  String get phone => 'رقم الموبايل';

  @override
  String get errorInvalidPhone => 'أدخل رقم موبايل مصري صحيح (11 رقم)';

  @override
  String get switchLanguage => 'English';
}
