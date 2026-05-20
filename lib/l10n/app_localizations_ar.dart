// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get splash => 'اكتشف صورك المفضلة';

  @override
  String get homeScreen => 'الصور';

  @override
  String get favScreen => 'الصور المفضلة';

  @override
  String get search => 'ابحث عن صور...';

  @override
  String get noFoundFav => 'لا توجد صور مفضلة';

  @override
  String get singInwelcom => 'مرحبًا بعودتك';

  @override
  String get singInwelcom1 => 'تسجيل الدخول';

  @override
  String get singInwelcom2 => 'ليس لديك حساب؟';

  @override
  String get singUpwelcom => 'مرحبًا،';

  @override
  String get singUpwelcom1 => 'اكتشف عالم الصور';

  @override
  String get singUpwelcom2 => 'انضم الآن';

  @override
  String get singUpwelcom3 => 'الاسم';

  @override
  String get singUpwelcom4 => 'العمر';

  @override
  String get singUpwelcom5 => 'البريد الإلكتروني';

  @override
  String get singUpwelcom6 => 'كلمة المرور';

  @override
  String get singUpwelcom7 => 'لديك حساب بالفعل؟';

  @override
  String get singUpwelcom8 => ' ابدأ الآن';

  @override
  String get singUpwelcom9 => 'المتابعة باستخدام Google';

  @override
  String get enterAge => 'الرجاء إدخال عمرك';

  @override
  String get enternumAge => 'يجب أن يكون العمر رقماً';

  @override
  String get enterName => 'ادخل اسمك من فضلك';

  @override
  String welcomeUser(Object name) {
    return 'مرحبا $name';
  }

  @override
  String get error => 'يوجد خطأ';

  @override
  String get errornumPhone => 'ادخل رقم الهاتف';

  @override
  String get continueButton => 'استمر';

  @override
  String get internetconnect => '⚠️ لا يوجد اتصال';

  @override
  String get internetmessage => 'تأكد من اتصالك بشبكة Wi-Fi أو بيانات الهاتف ';

  @override
  String get internettryagain => 'حاول مره اخري';

  @override
  String get completeyourProfile => 'أكمل بياناتك الشخصيه';

  @override
  String get nouserfound => 'لا يوجد بيانات مستخدم';

  @override
  String get welcomeBack => 'مرحباً برجوعك👋';

  @override
  String get googleFailed => 'التسجيل فشل';

  @override
  String get chooseProPic => 'أختر صوره لك';

  @override
  String get camera => 'كاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get myFav => 'صور المفضله';

  @override
  String get logOut => 'تسجيل خروج';
}
