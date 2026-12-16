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
  String get navMore => 'More';

  @override
  String get onboardingDone => 'Finish';

  @override
  String get onboardingLanguageTitle => 'Select Language';

  @override
  String get onboardingAppLanguage => 'App Language';

  @override
  String get onboardingPresentedByAsta => 'Presented by your AStA';

  @override
  String get onboardingStudyCourseTitle => 'Study Program';

  @override
  String get onboardingStudyCourseDescription =>
      'Choose your current study program to see events and news tailored to you.';

  @override
  String get onboardingPrivacyTitle => 'Privacy';

  @override
  String get onboardingEnablePushNotifications => 'Enable push notifications';

  @override
  String get onboardingDecline => 'No, I\'d rather not.';

  @override
  String get onboardingAccept => 'Yes, no problem';

  @override
  String get onboardingThemeTitle => 'Theme';

  @override
  String get onboardingThemeDescription =>
      'High contrast or subtle. Day or night.\nChoose your design.';

  @override
  String get onboardingThemeSystem => 'System';

  @override
  String get onboardingThemeLight => 'Light';

  @override
  String get onboardingThemeDark => 'Dark';

  @override
  String get onboardingFeedbackTitle => 'Feedback';

  @override
  String get onboardingFirebaseDescription =>
      'To send you notifications about spontaneous events and dates around the university, we currently use Firebase, a service provided by Google.\nIf you prefer not to use this, we respect your choice.\nLater this year, we will introduce a Google-free alternative.';

  @override
  String get onboardingPrivacyText =>
      'To receive push notifications from the Campus App, I agree that personal data (IP address, subscribed topics) will be transmitted to Google servers in the USA. I am aware that an adequate level of data protection is not guaranteed in the USA and that U.S. authorities may access this data without me being informed.\nFurther information can be found in our privacy policy.\nThis consent can be revoked at any time under \"Settings\".';

  @override
  String get onboardingFeedbackDescription =>
      'Do you have an idea on how we can improve something?\nMissing a feature in the app? Just write to us!\n\nHelp shape your Campus App—whether through feedback, suggestions, or by actively contributing to development.\n\nYou can reach us through the following channels:';

  @override
  String get moreTitle => 'Settings & More';

  @override
  String get moreBikeWorkshop => 'Bike Workshop';

  @override
  String get moreSocialCounseling => 'Social Counseling';

  @override
  String get moreDanceClub => 'Dance Club';

  @override
  String get moreSectionUsefulLinks => 'Useful Links';

  @override
  String get moreUniversitySports => 'University Sports';

  @override
  String get moreAntiDiscrimination => 'What to do about discrimination?';

  @override
  String get moreSectionHealthPartner =>
      'Health Partner - Techniker Krankenkasse';

  @override
  String get moreHealthAdvisor => 'Marc Rohde (University Advisor)';

  @override
  String get moreTkAppointmentService => 'TK Appointment Service';

  @override
  String get moreSectionOther => 'Other';

  @override
  String get morePrivacyPolicy => 'Privacy Policy';

  @override
  String get moreImprint => 'Imprint';

  @override
  String get moreUsedResources => 'Used Resources';

  @override
  String get moreFeedback => 'Feedback';

  @override
  String get navSettingsDescription =>
      'Set the order of the tabs and mark which page should be shown first when the app starts.';

  @override
  String get navSettingsHint =>
      'The dot marks the start page. Press and hold the handle on the right to change the order.';

  @override
  String get walletTicketUpdated => 'Ticket updated!';

  @override
  String get walletTicketExpiredWarning => 'Ticket may have expired!';

  @override
  String get walletReenterLogin => 'Please re-enter your login credentials.';

  @override
  String get walletMensaBalance => 'Mensa Balance';

  @override
  String get walletCampusAbc => 'Campus ABC';

  @override
  String get walletFutureFeaturesInfo =>
      'This section will be continuously expanded in future versions to integrate useful tools into the app.';

  @override
  String get walletTicketTitle => 'Deutschlandsemesterticket';

  @override
  String walletTicketBirthdate(String date) {
    return 'Date of birth: $date';
  }

  @override
  String walletTicketValidFrom(String date) {
    return 'From: $date';
  }

  @override
  String walletTicketValidTill(String date) {
    return 'To: $date';
  }

  @override
  String walletTicketValidityRegion(String region) {
    return 'Validity area: $region';
  }

  @override
  String walletTicketIssued(String date) {
    return 'Issued: $date';
  }

  @override
  String get walletAddSemesterTicket => 'Add your semester ticket';

  @override
  String get walletLeitwarteTitle => 'RUB Emergency Control Center';

  @override
  String get walletLeitwarteSubtitle => 'Staffed 24/7 for any emergencies';

  @override
  String get mensaBalanceCardDetected => 'Mensa card detected!';

  @override
  String get mensaBalanceReadError => 'Error reading card!';

  @override
  String get mensaBalanceMultipleTags =>
      'Multiple NFC tags found! Please try again.';

  @override
  String get mensaBalanceScanPrompt => 'Scan your card.';

  @override
  String get mensaBalanceLabel => 'Balance: ';

  @override
  String mensaBalanceLastTransaction(String amount) {
    return 'Last transaction: -$amount €';
  }

  @override
  String get mensaBalanceScanTitle => 'Scan card';

  @override
  String get mensaBalanceScanDescription =>
      'Hold your student ID against your smartphone to scan it.';

  @override
  String get mensaBalanceNfcDisabledTitle => 'NFC disabled';

  @override
  String get mensaBalanceNfcDisabledDescription =>
      'NFC must be enabled to read your AKAFÖ balance.';

  @override
  String mensaBalanceLastBalance(String amount) {
    return 'Last balance: $amount €';
  }

  @override
  String mensaBalanceLastScannedTransaction(String amount) {
    return 'Last scanned transaction: -$amount €';
  }

  @override
  String get ticketLoginRubId => 'RUB LoginID';

  @override
  String get ticketLoginRubPassword => 'RUB Password';

  @override
  String get ticketLoginFillBothFields => 'Please fill in both fields!';

  @override
  String get ticketLoginCheckInternet =>
      'Please check your internet connection!';

  @override
  String get ticketLoginInvalidCredentials =>
      'Incorrect LoginID and/or password!';

  @override
  String get ticketLoginLoadError => 'Error loading the ticket!';

  @override
  String get ticketLoginDataPrivacyNote =>
      'Your credentials are stored encrypted on your device and are only sent to the RUB when logging in.';

  @override
  String get mensaPreferences => 'Preferences';

  @override
  String get mensaAllergens => 'Allergens';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get mensaOpeningHoursClosed => 'Opening hours: Closed';

  @override
  String mensaOpeningHoursRange(String open, String close) {
    return 'Opening hours: $open - $close';
  }

  @override
  String mensaOpenRange(String open, String close) {
    return 'Open: $open - $close';
  }

  @override
  String mensaRemainingTime(String time) {
    return 'Time remaining: $time';
  }

  @override
  String mensaMenuFrom(String date) {
    return 'Menu for $date';
  }

  @override
  String get mensaFlatPrice => 'flat rate';

  @override
  String get mensaNoMenuAvailable => 'No menu available.';

  @override
  String get mensaPreferencesOnly => 'Only';

  @override
  String get mensaAvoid => 'Avoid';

  @override
  String get mensaPrefVegetarian => 'Vegetarian';

  @override
  String get mensaPrefVegan => 'Vegan';

  @override
  String get mensaPrefHalal => 'Halal';

  @override
  String get mensaPrefAlcohol => 'Alcohol';

  @override
  String get mensaPrefFish => 'Fish';

  @override
  String get mensaPrefPoultry => 'Poultry';

  @override
  String get mensaPrefLamb => 'Lamb';

  @override
  String get mensaPrefBeef => 'Beef';

  @override
  String get mensaPrefPork => 'Pork';

  @override
  String get mensaPrefVenison => 'Venison';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenWheat => 'Wheat';

  @override
  String get allergenRye => 'Rye';

  @override
  String get allergenBarley => 'Barley';

  @override
  String get allergenOats => 'Oats';

  @override
  String get allergenSpelt => 'Spelt';

  @override
  String get allergenKamut => 'Kamut';

  @override
  String get allergenCrustaceans => 'Crustaceans';

  @override
  String get allergenEggs => 'Eggs';

  @override
  String get allergenFish => 'Fish';

  @override
  String get allergenPeanuts => 'Peanuts';

  @override
  String get allergenSoybeans => 'Soybeans';

  @override
  String get allergenMilk => 'Milk';

  @override
  String get allergenTreeNuts => 'Tree nuts';

  @override
  String get allergenAlmond => 'Almond';

  @override
  String get allergenHazelnut => 'Hazelnut';

  @override
  String get allergenWalnut => 'Walnut';

  @override
  String get allergenCashew => 'Cashew';

  @override
  String get allergenPecan => 'Pecan';

  @override
  String get allergenBrazilNut => 'Brazil nut';

  @override
  String get allergenPistachio => 'Pistachio';

  @override
  String get allergenMacadamia => 'Macadamia / Queensland nut';

  @override
  String get allergenCelery => 'Celery';

  @override
  String get allergenMustard => 'Mustard';

  @override
  String get allergenSesame => 'Sesame seeds';

  @override
  String get allergenSulfurDioxide => 'Sulfur dioxide';

  @override
  String get allergenLupins => 'Lupins';

  @override
  String get allergenMollusks => 'Mollusks';

  @override
  String get mensaTranslateToggleOff => 'Translate menus (on-device)';

  @override
  String get mensaTranslateToggleOn => 'Menus auto-translated';

  @override
  String get mensaTranslateShowOriginalHint =>
      'Turn off to see original German names';

  @override
  String get mensaTranslateDownloading => 'Downloading language model...';

  @override
  String get mensaTranslateInProgress => 'Translating menus...';

  @override
  String get mensaTranslateDialogTitle => 'Download Translation Model?';

  @override
  String get mensaTranslateDialogBody =>
      'The cafeteria menus are provided in German. To translate them into your selected language, the app can download an offline Google ML Kit language model once (approx. 30–60 MB).\n\nThe model files are downloaded from Google servers. Afterwards, all translations run completely locally on your device—no data is sent to Google.';

  @override
  String get mensaTranslateDialogConfirm => 'Agree & Download';

  @override
  String get mensaTranslateDownloadFailed =>
      'Download failed. Please check your internet connection.';
}
