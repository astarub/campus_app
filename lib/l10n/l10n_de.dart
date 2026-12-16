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

  @override
  String get navFeed => 'Feed';

  @override
  String get navEvents => 'Events';

  @override
  String get navCoupons => 'Coupons';

  @override
  String get navNavigation => 'Navigation';

  @override
  String get navMensa => 'Mensa';

  @override
  String get navWallet => 'Wallet';

  @override
  String get navEmail => 'Email';

  @override
  String get navMore => 'Mehr';

  @override
  String get onboardingDone => 'Abschließen';

  @override
  String get onboardingLanguageTitle => 'Sprache auswählen';

  @override
  String get onboardingAppLanguage => 'App-Sprache';

  @override
  String get onboardingPresentedByAsta => 'Präsentiert von deinem AStA';

  @override
  String get onboardingStudyCourseTitle => 'Studiengang';

  @override
  String get onboardingStudyCourseDescription =>
      'Wähle deinen aktuellen Studiengang, um für dich passende Events und News anzuzeigen.';

  @override
  String get onboardingPrivacyTitle => 'Datenschutz';

  @override
  String get onboardingEnablePushNotifications =>
      'Push-Benachrichtigungen aktivieren';

  @override
  String get onboardingDecline => 'Nein, möchte ich nicht.';

  @override
  String get onboardingAccept => 'Ja, kein Problem';

  @override
  String get onboardingThemeTitle => 'Theme';

  @override
  String get onboardingThemeDescription =>
      'Kontrastreich oder unauffällig. Tag oder Nacht.\nWähle dein Design.';

  @override
  String get onboardingThemeSystem => 'System';

  @override
  String get onboardingThemeLight => 'Hell';

  @override
  String get onboardingThemeDark => 'Dunkel';

  @override
  String get onboardingFeedbackTitle => 'Feedback';

  @override
  String get onboardingFirebaseDescription =>
      'Um dir Benachrichtigungen über spontane Events und Termine rund um die Uni schicken zu können, verwenden wir derzeit Firebase, einen Service von Google.\nSolltest du dies nicht wollen, respektieren wir das.\nIm weiteren Verlauf des Jahres werden wir dafür eine Google-freie Alternative einführen.';

  @override
  String get onboardingPrivacyText =>
      'Um Push-Benachrichtigungen aus der Campus APP zu erhalten, bin ich damit einverstanden, dass personenbezogene Daten (IP-Adresse, abonnierte Themen) an Server der Firma Google in die USA übertragen werden. Mir ist bekannt, dass in den USA kein angemessenes Datenschutzniveau gewährleistet ist und es sein kann, dass amerikanische Behörden auf diese Daten zugreifen und ich über diesen Zugriff nicht informiert werde.\nWeitere Informationen findet ihr in unserer Datenschutzerklärung.\nDiese Einwilligung kann jederzeit unter „Einstellungen“ widerrufen werden.';

  @override
  String get onboardingFeedbackDescription =>
      'Du hast eine Idee, wie wir etwas besser machen können?\nDir fehlt etwas in der App? Dann schreib uns einfach!\n\nGestalte deine Campus App mit, ob durch Feedback, Vorschläge, oder gar durch aktive Mitarbeit in der Entwicklung.\n\nFolgende Kanäle stehen dir zur Verfügung, um uns zu erreichen:';

  @override
  String get moreTitle => 'Einstellungen & Mehr';

  @override
  String get moreBikeWorkshop => 'Fahrradwerkstatt';

  @override
  String get moreSocialCounseling => 'Sozialberatung';

  @override
  String get moreDanceClub => 'Tanzkreis';

  @override
  String get moreSectionUsefulLinks => 'Nützliche Links';

  @override
  String get moreUniversitySports => 'Hochschulsport';

  @override
  String get moreAntiDiscrimination => 'Was tun bei Diskriminierung?';

  @override
  String get moreSectionHealthPartner =>
      'Gesundheitspartner - Techniker Krankenkasse';

  @override
  String get moreHealthAdvisor => 'Marc Rohde (Hochschulberater)';

  @override
  String get moreTkAppointmentService => 'TK-TerminService';

  @override
  String get moreSectionOther => 'Sonstiges';

  @override
  String get morePrivacyPolicy => 'Datenschutz';

  @override
  String get moreImprint => 'Impressum';

  @override
  String get moreUsedResources => 'Verwendete Ressourcen';

  @override
  String get moreFeedback => 'Feedback';

  @override
  String get navSettingsDescription =>
      'Lege die Reihenfolge der Tabs fest und markiere, welche Seite beim Start der App zuerst angezeigt werden soll.';

  @override
  String get navSettingsHint =>
      'Der Punkt markiert die Startseite. Halte den Griff rechts gedrückt, um die Reihenfolge zu ändern.';

  @override
  String get walletTicketUpdated => 'Ticket aktualisiert!';

  @override
  String get walletTicketExpiredWarning => 'Ticket ist eventuell abgelaufen!';

  @override
  String get walletReenterLogin => 'Gib deine Login-Daten erneut ein.';

  @override
  String get walletMensaBalance => 'Mensa Guthaben';

  @override
  String get walletCampusAbc => 'Campus ABC';

  @override
  String get walletFutureFeaturesInfo =>
      'Dieser Bereich wird in zukünftigen Versionen stetig ergänzt, um nützliche Hilfen in die App zu integrieren.';

  @override
  String get walletTicketTitle => 'Deutschlandsemesterticket';

  @override
  String walletTicketBirthdate(String date) {
    return 'Geburtsdatum: $date';
  }

  @override
  String walletTicketValidFrom(String date) {
    return 'Von: $date';
  }

  @override
  String walletTicketValidTill(String date) {
    return 'Bis: $date';
  }

  @override
  String walletTicketValidityRegion(String region) {
    return 'Geltungsbereich: $region';
  }

  @override
  String walletTicketIssued(String date) {
    return 'Ausgestellt: $date';
  }

  @override
  String get walletAddSemesterTicket => 'Füge dein Semesterticket hinzu';

  @override
  String get walletLeitwarteTitle => 'Leitwarte der RUB';

  @override
  String get walletLeitwarteSubtitle => '24/7 besetzt, für jegliche Notfälle';

  @override
  String get mensaBalanceCardDetected => 'Mensakarte erkannt!';

  @override
  String get mensaBalanceReadError => 'Fehler beim Auslesen!';

  @override
  String get mensaBalanceMultipleTags =>
      'Mehrere NFC-Tags gefunden! Versuche es noch einmal.';

  @override
  String get mensaBalanceScanPrompt => 'Scanne deine Karte.';

  @override
  String get mensaBalanceLabel => 'Guthaben: ';

  @override
  String mensaBalanceLastTransaction(String amount) {
    return 'Letzte Abbuchung: -$amount €';
  }

  @override
  String get mensaBalanceScanTitle => 'Karte scannen';

  @override
  String get mensaBalanceScanDescription =>
      'Halte deinen Studierendenausweis an dein Smartphone, um ihn zu scannen.';

  @override
  String get mensaBalanceNfcDisabledTitle => 'NFC deaktiviert';

  @override
  String get mensaBalanceNfcDisabledDescription =>
      'Um dein AKAFÖ Guthaben auslesen zu können, muss NFC aktiviert sein.';

  @override
  String mensaBalanceLastBalance(String amount) {
    return 'Letztes Guthaben: $amount €';
  }

  @override
  String mensaBalanceLastScannedTransaction(String amount) {
    return 'Letzte gescannte Abbuchung: -$amount €';
  }

  @override
  String get ticketLoginRubId => 'RUB LoginID';

  @override
  String get ticketLoginRubPassword => 'RUB Passwort';

  @override
  String get ticketLoginFillBothFields => 'Bitte fülle beide Felder aus!';

  @override
  String get ticketLoginCheckInternet => 'Überprüfe deine Internetverbindung!';

  @override
  String get ticketLoginInvalidCredentials =>
      'Falsche LoginID und/oder Passwort!';

  @override
  String get ticketLoginLoadError => 'Fehler beim Laden des Tickets!';

  @override
  String get ticketLoginDataPrivacyNote =>
      'Deine Daten werden verschlüsselt auf deinem Gerät gespeichert und nur bei der Anmeldung an die RUB gesendet.';

  @override
  String get mensaPreferences => 'Präferenzen';

  @override
  String get mensaAllergens => 'Allergene';

  @override
  String get weekdayMon => 'Mo';

  @override
  String get weekdayTue => 'Di';

  @override
  String get weekdayWed => 'Mi';

  @override
  String get weekdayThu => 'Do';

  @override
  String get weekdayFri => 'Fr';

  @override
  String get mensaOpeningHoursClosed => 'Öffnungszeiten: Geschlossen';

  @override
  String mensaOpeningHoursRange(String open, String close) {
    return 'Öffnungszeiten: $open - $close Uhr';
  }

  @override
  String mensaOpenRange(String open, String close) {
    return 'Geöffnet: $open - $close Uhr';
  }

  @override
  String mensaRemainingTime(String time) {
    return 'Verbleibende Zeit: $time';
  }

  @override
  String mensaMenuFrom(String date) {
    return 'Speiseplan vom $date';
  }

  @override
  String get mensaFlatPrice => 'pauschal';

  @override
  String get mensaNoMenuAvailable => 'Kein Speiseplan verfügbar.';

  @override
  String get mensaPreferencesOnly => 'Ausschließlich';

  @override
  String get mensaAvoid => 'Vermeiden von';

  @override
  String get mensaPrefVegetarian => 'Vegetarisch';

  @override
  String get mensaPrefVegan => 'Vegan';

  @override
  String get mensaPrefHalal => 'Halal';

  @override
  String get mensaPrefAlcohol => 'Alkohol';

  @override
  String get mensaPrefFish => 'Fisch';

  @override
  String get mensaPrefPoultry => 'Geflügel';

  @override
  String get mensaPrefLamb => 'Lamm';

  @override
  String get mensaPrefBeef => 'Rind';

  @override
  String get mensaPrefPork => 'Schwein';

  @override
  String get mensaPrefVenison => 'Wild';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenWheat => 'Weizen';

  @override
  String get allergenRye => 'Roggen';

  @override
  String get allergenBarley => 'Gerste';

  @override
  String get allergenOats => 'Hafer';

  @override
  String get allergenSpelt => 'Dinkel';

  @override
  String get allergenKamut => 'Kamut';

  @override
  String get allergenCrustaceans => 'Krebstiere';

  @override
  String get allergenEggs => 'Eier';

  @override
  String get allergenFish => 'Fisch';

  @override
  String get allergenPeanuts => 'Erdnüsse';

  @override
  String get allergenSoybeans => 'Sojabohnen';

  @override
  String get allergenMilk => 'Milch';

  @override
  String get allergenTreeNuts => 'Schalenfrüchte';

  @override
  String get allergenAlmond => 'Mandel';

  @override
  String get allergenHazelnut => 'Haselnuss';

  @override
  String get allergenWalnut => 'Walnuss';

  @override
  String get allergenCashew => 'Cashewnuss';

  @override
  String get allergenPecan => 'Pekannuss';

  @override
  String get allergenBrazilNut => 'Paranuss';

  @override
  String get allergenPistachio => 'Pistazie';

  @override
  String get allergenMacadamia => 'Macadamia/Queenslandnuss';

  @override
  String get allergenCelery => 'Sellerie';

  @override
  String get allergenMustard => 'Senf';

  @override
  String get allergenSesame => 'Sesamsamen';

  @override
  String get allergenSulfurDioxide => 'Schwefeldioxid';

  @override
  String get allergenLupins => 'Lupinen';

  @override
  String get allergenMollusks => 'Weichtiere';

  @override
  String get mensaTranslateToggleOff => 'Speisepläne übersetzen (lokal)';

  @override
  String get mensaTranslateToggleOn => 'Speisepläne automatisch übersetzt';

  @override
  String get mensaTranslateShowOriginalHint =>
      'Ausschalten für deutsche Originalnamen';

  @override
  String get mensaTranslateDownloading =>
      'Sprachmodell wird heruntergeladen...';

  @override
  String get mensaTranslateInProgress => 'Speisepläne werden übersetzt...';

  @override
  String get mensaTranslateDialogTitle => 'Übersetzungsmodell herunterladen?';

  @override
  String get mensaTranslateDialogBody =>
      'Die Speisepläne werden auf Deutsch bereitgestellt. Um sie in deine gewählte Sprache zu übersetzen, kann die App einmalig ein Offline-Sprachmodell von Google ML Kit herunterladen (ca. 30–60 MB).\n\nDie Modelldateien werden von Google-Servern geladen. Danach laufen alle Übersetzungen vollständig lokal auf deinem Gerät – es werden keine Daten an Google gesendet.';

  @override
  String get mensaTranslateDialogConfirm => 'Zustimmen & Laden';

  @override
  String get mensaTranslateDownloadFailed =>
      'Download fehlgeschlagen. Bitte überprüfe deine Internetverbindung.';
}
