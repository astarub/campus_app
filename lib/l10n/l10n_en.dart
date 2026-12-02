// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World!';

  @override
  String get serverFailureMessage => 'Could not load server data.';

  @override
  String get generalFailureMessage => 'An error has occurred.';

  @override
  String get errorMessage => 'Error.';

  @override
  String get unexpectedError => 'An unexpected error occured...';

  @override
  String get invalid2FATokenFailureMessage =>
      'Your TOTP is incorrect. Please try again!';

  @override
  String get invalidLoginIDAndPasswordFailureMessage =>
      'The credentials are invalid!';

  @override
  String get welcome => 'Welcome!';

  @override
  String get login_prompt => 'Please login with your RUB-ID and password.';

  @override
  String get rubid => 'Login-ID of your RUB-Account';

  @override
  String get password => 'Password';

  @override
  String get login => 'Login';

  @override
  String get empty_input_field => 'Please enter your credentials!';

  @override
  String get login_error => 'Invalid input!';

  @override
  String get login_success => 'Successfully logged in!';

  @override
  String get login_already => 'Allready logged in.';

  @override
  String get enter_totp => 'Please enter your TOTP.';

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
