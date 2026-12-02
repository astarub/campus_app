// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get helloWorld => 'مرحبًا بالعالم!';

  @override
  String get serverFailureMessage => 'تعذر تحميل بيانات الخادم.';

  @override
  String get generalFailureMessage => 'حدث خطأ.';

  @override
  String get errorMessage => 'خطأ.';

  @override
  String get unexpectedError => 'حدث خطأ غير متوقع...';

  @override
  String get invalid2FATokenFailureMessage =>
      'رمز التحقق غير صحيح. يرجى المحاولة مرة أخرى!';

  @override
  String get invalidLoginIDAndPasswordFailureMessage =>
      'بيانات تسجيل الدخول غير صحيحة!';

  @override
  String get welcome => 'مرحبًا!';

  @override
  String get login_prompt =>
      'يرجى تسجيل الدخول باستخدام معرف RUB وكلمة المرور.';

  @override
  String get rubid => 'معرف تسجيل الدخول لحساب RUB الخاص بك';

  @override
  String get password => 'كلمة المرور';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get empty_input_field => 'يرجى إدخال بيانات تسجيل الدخول!';

  @override
  String get login_error => 'إدخال غير صالح!';

  @override
  String get login_success => 'تم تسجيل الدخول بنجاح!';

  @override
  String get login_already => 'أنت مسجل الدخول بالفعل.';

  @override
  String get enter_totp => 'يرجى إدخال رمز التحقق.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionTheming => 'Theming';

  @override
  String get settingsSystemDarkmode => 'System Dark Mode';

  @override
  String get settingsDarkmode => 'Dark Mode';

  @override
  String get settingsSectionGeneral => 'Personal Data';

  @override
  String get settingsStudyCourse => 'Study Program';

  @override
  String get settingsChange => 'Change';

  @override
  String get settingsSectionBehavior => 'Behavior';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDialogTitle => 'Select Language';

  @override
  String get settingsStartPageNavbar => 'Start Page & Navbar';

  @override
  String get settingsExternalBrowser => 'Use external browser for links';

  @override
  String get settingsSystemTextScaling => 'Use system font size';

  @override
  String get settingsFullscreenTicket =>
      'Fullscreen QR code for semester ticket';

  @override
  String get settingsSectionPrivacy => 'Privacy';

  @override
  String get settingsGoogleServices => 'Google Services for notifications';

  @override
  String get settingsSectionPushNotifications => 'Push Notifications';

  @override
  String get settingsSavedEventsNotifications =>
      'Notifications for saved events';

  @override
  String get settingsSectionEmailClient => 'Email Client';

  @override
  String get settingsEmailSetupHint =>
      'Set up the email client to change these settings.';

  @override
  String get settingsDisplayName => 'Display Name';

  @override
  String get settingsChangeDisplayName => 'Change display name';

  @override
  String get settingsSaveFailed => 'Failed to save!';

  @override
  String get settingsEmailNotifications => 'Email notifications';

  @override
  String get settingsEmailNotificationDetails =>
      'Show sender and subject in notifications';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';
}
