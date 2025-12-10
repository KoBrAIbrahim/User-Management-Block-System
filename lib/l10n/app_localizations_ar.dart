// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إدارة المستخدمين';

  @override
  String get users => 'المستخدمون';

  @override
  String get blockedUsers => 'المستخدمون المحظورون';

  @override
  String get searchUsers => 'البحث عن مستخدمين...';

  @override
  String get blockUser => 'حظر المستخدم';

  @override
  String get unblockUser => 'إلغاء الحظر';

  @override
  String get confirmBlock => 'تأكيد الحظر';

  @override
  String get confirmUnblock => 'تأكيد إلغاء الحظر';

  @override
  String get blockUserMessage => 'هل أنت متأكد من حظر هذا المستخدم؟';

  @override
  String get unblockUserMessage => 'هل أنت متأكد من إلغاء حظر هذا المستخدم؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get noUsers => 'لا يوجد مستخدمين';

  @override
  String get noBlockedUsers => 'لا يوجد مستخدمين محظورين';

  @override
  String get error => 'خطأ';

  @override
  String get errorLoadingUsers =>
      'فشل تحميل المستخدمين. يرجى المحاولة مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get userBlocked => 'تم حظر المستخدم بنجاح';

  @override
  String get userUnblocked => 'تم إلغاء حظر المستخدم بنجاح';

  @override
  String get settings => 'الإعدادات';

  @override
  String get theme => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get systemMode => 'افتراضي النظام';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';
}
