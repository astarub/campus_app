// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get helloWorld => 'Hallo Welt!';

  @override
  String get serverFailureMessage =>
      'Serverdaten konnten nicht geladen werden.';

  @override
  String get generalFailureMessage => 'Ein Fehler ist aufgetreten.';

  @override
  String get errorMessage => 'Fehler.';

  @override
  String get unexpectedError => 'Ein unerwarteter Fehler ist aufgetreten...';

  @override
  String get invalid2FATokenFailureMessage =>
      'Dein Einmalcode (TOTP) is ungültig. Bitte versuche es erneut!';

  @override
  String get invalidLoginIDAndPasswordFailureMessage =>
      'Die Anmeldedaten sind ungültig!';

  @override
  String get welcome => 'Willkommen!';

  @override
  String get login_prompt =>
      'Bitte melde dich mit deiner RUB-ID und deinem Passwort an.';

  @override
  String get rubid => 'Login-ID von deinem RUB-Account';

  @override
  String get password => 'Passwort';

  @override
  String get login => 'Anmelden';

  @override
  String get empty_input_field => 'Bitte gib deine Anmeldedaten ein!';

  @override
  String get login_error => 'Ungültige Eingabe!';

  @override
  String get login_success => 'Erfolgreich angemeldet!';

  @override
  String get login_already => 'Du bist bereits angemeldet.';

  @override
  String get enter_totp => 'Bitte gib deinen Einmalcode (TOTP) ein.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSectionTheming => 'Theming';

  @override
  String get settingsSystemDarkmode => 'System Darkmode';

  @override
  String get settingsDarkmode => 'Darkmode';

  @override
  String get settingsSectionGeneral => 'Stammdaten';

  @override
  String get settingsStudyCourse => 'Studiengang';

  @override
  String get settingsChange => 'Ändern';

  @override
  String get settingsSectionBehavior => 'Verhalten';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageDialogTitle => 'Sprache auswählen';

  @override
  String get settingsStartPageNavbar => 'Startseite & Navbar';

  @override
  String get settingsExternalBrowser => 'Verwende externen Browser für Links';

  @override
  String get settingsSystemTextScaling => 'Verwende Textgröße vom System';

  @override
  String get settingsFullscreenTicket =>
      'Vollbildschirmmodus QR-Code Semesterticket';

  @override
  String get settingsSectionPrivacy => 'Datenschutz';

  @override
  String get settingsGoogleServices => 'Google Services für Benachrichtigungen';

  @override
  String get settingsSectionPushNotifications => 'Push-Benachrichtigungen';

  @override
  String get settingsSavedEventsNotifications =>
      'Benachrichtigungen für gespeicherte Events';

  @override
  String get settingsSectionEmailClient => 'Email Client';

  @override
  String get settingsEmailSetupHint =>
      'Richte den Email Client ein, um hier die Einstellungen ändern zu können.';

  @override
  String get settingsDisplayName => 'Anzeigename';

  @override
  String get settingsChangeDisplayName => 'Anzeigenamen ändern';

  @override
  String get settingsSaveFailed => 'Speicherung fehlgeschlagen!';

  @override
  String get settingsEmailNotifications => 'Email Benachrichtigungen';

  @override
  String get settingsEmailNotificationDetails =>
      'Absender und Betreff in Benachrichtigungen anzeigen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';
}
