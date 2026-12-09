import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ar.dart';
import 'l10n_de.dart';
import 'l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en')
  ];

  /// No description provided for @helloWorld.
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// No description provided for @serverFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not load server data.'**
  String get serverFailureMessage;

  /// No description provided for @generalFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'An error has occurred.'**
  String get generalFailureMessage;

  /// No description provided for @errorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error.'**
  String get errorMessage;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occured...'**
  String get unexpectedError;

  /// No description provided for @invalid2FATokenFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Your TOTP is incorrect. Please try again!'**
  String get invalid2FATokenFailureMessage;

  /// No description provided for @invalidLoginIDAndPasswordFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'The credentials are invalid!'**
  String get invalidLoginIDAndPasswordFailureMessage;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// No description provided for @login_prompt.
  ///
  /// In en, this message translates to:
  /// **'Please login with your RUB-ID and password.'**
  String get login_prompt;

  /// No description provided for @rubid.
  ///
  /// In en, this message translates to:
  /// **'Login-ID of your RUB-Account'**
  String get rubid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @empty_input_field.
  ///
  /// In en, this message translates to:
  /// **'Please enter your credentials!'**
  String get empty_input_field;

  /// No description provided for @login_error.
  ///
  /// In en, this message translates to:
  /// **'Invalid input!'**
  String get login_error;

  /// No description provided for @login_success.
  ///
  /// In en, this message translates to:
  /// **'Successfully logged in!'**
  String get login_success;

  /// No description provided for @login_already.
  ///
  /// In en, this message translates to:
  /// **'Allready logged in.'**
  String get login_already;

  /// No description provided for @enter_totp.
  ///
  /// In en, this message translates to:
  /// **'Please enter your TOTP.'**
  String get enter_totp;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSectionTheming.
  ///
  /// In en, this message translates to:
  /// **'Theming'**
  String get settingsSectionTheming;

  /// No description provided for @settingsSystemDarkmode.
  ///
  /// In en, this message translates to:
  /// **'System Dark Mode'**
  String get settingsSystemDarkmode;

  /// No description provided for @settingsDarkmode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get settingsDarkmode;

  /// No description provided for @settingsSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get settingsSectionGeneral;

  /// No description provided for @settingsStudyCourse.
  ///
  /// In en, this message translates to:
  /// **'Study Program'**
  String get settingsStudyCourse;

  /// No description provided for @settingsChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get settingsChange;

  /// No description provided for @settingsSectionBehavior.
  ///
  /// In en, this message translates to:
  /// **'Behavior'**
  String get settingsSectionBehavior;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get settingsLanguageDialogTitle;

  /// No description provided for @settingsStartPageNavbar.
  ///
  /// In en, this message translates to:
  /// **'Start Page & Navbar'**
  String get settingsStartPageNavbar;

  /// No description provided for @settingsExternalBrowser.
  ///
  /// In en, this message translates to:
  /// **'Use external browser for links'**
  String get settingsExternalBrowser;

  /// No description provided for @settingsSystemTextScaling.
  ///
  /// In en, this message translates to:
  /// **'Use system font size'**
  String get settingsSystemTextScaling;

  /// No description provided for @settingsFullscreenTicket.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen QR code for semester ticket'**
  String get settingsFullscreenTicket;

  /// No description provided for @settingsSectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsSectionPrivacy;

  /// No description provided for @settingsGoogleServices.
  ///
  /// In en, this message translates to:
  /// **'Google Services for notifications'**
  String get settingsGoogleServices;

  /// No description provided for @settingsSectionPushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get settingsSectionPushNotifications;

  /// No description provided for @settingsSavedEventsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications for saved events'**
  String get settingsSavedEventsNotifications;

  /// No description provided for @settingsSectionEmailClient.
  ///
  /// In en, this message translates to:
  /// **'Email Client'**
  String get settingsSectionEmailClient;

  /// No description provided for @settingsEmailSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Set up the email client to change these settings.'**
  String get settingsEmailSetupHint;

  /// No description provided for @settingsDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get settingsDisplayName;

  /// No description provided for @settingsChangeDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Change display name'**
  String get settingsChangeDisplayName;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save!'**
  String get settingsSaveFailed;

  /// No description provided for @settingsEmailNotifications.
  ///
  /// In en, this message translates to:
  /// **'Email notifications'**
  String get settingsEmailNotifications;

  /// No description provided for @settingsEmailNotificationDetails.
  ///
  /// In en, this message translates to:
  /// **'Show sender and subject in notifications'**
  String get settingsEmailNotificationDetails;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @navFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// No description provided for @navEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get navEvents;

  /// No description provided for @navCoupons.
  ///
  /// In en, this message translates to:
  /// **'Coupons'**
  String get navCoupons;

  /// No description provided for @navNavigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navNavigation;

  /// No description provided for @navMensa.
  ///
  /// In en, this message translates to:
  /// **'Mensa'**
  String get navMensa;

  /// No description provided for @navWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get navWallet;

  /// No description provided for @navEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get navEmail;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @onboardingDone.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingDone;

  /// No description provided for @onboardingLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get onboardingLanguageTitle;

  /// No description provided for @onboardingAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get onboardingAppLanguage;

  /// No description provided for @onboardingPresentedByAsta.
  ///
  /// In en, this message translates to:
  /// **'Presented by your AStA'**
  String get onboardingPresentedByAsta;

  /// No description provided for @onboardingStudyCourseTitle.
  ///
  /// In en, this message translates to:
  /// **'Study Program'**
  String get onboardingStudyCourseTitle;

  /// No description provided for @onboardingStudyCourseDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose your current study program to see events and news tailored to you.'**
  String get onboardingStudyCourseDescription;

  /// No description provided for @onboardingPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get onboardingPrivacyTitle;

  /// No description provided for @onboardingEnablePushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable push notifications'**
  String get onboardingEnablePushNotifications;

  /// No description provided for @onboardingDecline.
  ///
  /// In en, this message translates to:
  /// **'No, I\'d rather not.'**
  String get onboardingDecline;

  /// No description provided for @onboardingAccept.
  ///
  /// In en, this message translates to:
  /// **'Yes, no problem'**
  String get onboardingAccept;

  /// No description provided for @onboardingThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get onboardingThemeTitle;

  /// No description provided for @onboardingThemeDescription.
  ///
  /// In en, this message translates to:
  /// **'High contrast or subtle. Day or night.\nChoose your design.'**
  String get onboardingThemeDescription;

  /// No description provided for @onboardingThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get onboardingThemeSystem;

  /// No description provided for @onboardingThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get onboardingThemeLight;

  /// No description provided for @onboardingThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get onboardingThemeDark;

  /// No description provided for @onboardingFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get onboardingFeedbackTitle;

  /// No description provided for @onboardingFirebaseDescription.
  ///
  /// In en, this message translates to:
  /// **'To send you notifications about spontaneous events and dates around the university, we currently use Firebase, a service provided by Google.\nIf you prefer not to use this, we respect your choice.\nLater this year, we will introduce a Google-free alternative.'**
  String get onboardingFirebaseDescription;

  /// No description provided for @onboardingPrivacyText.
  ///
  /// In en, this message translates to:
  /// **'To receive push notifications from the Campus App, I agree that personal data (IP address, subscribed topics) will be transmitted to Google servers in the USA. I am aware that an adequate level of data protection is not guaranteed in the USA and that U.S. authorities may access this data without me being informed.\nFurther information can be found in our privacy policy.\nThis consent can be revoked at any time under \"Settings\".'**
  String get onboardingPrivacyText;

  /// No description provided for @onboardingFeedbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you have an idea on how we can improve something?\nMissing a feature in the app? Just write to us!\n\nHelp shape your Campus App—whether through feedback, suggestions, or by actively contributing to development.\n\nYou can reach us through the following channels:'**
  String get onboardingFeedbackDescription;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings & More'**
  String get moreTitle;

  /// No description provided for @moreBikeWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Bike Workshop'**
  String get moreBikeWorkshop;

  /// No description provided for @moreSocialCounseling.
  ///
  /// In en, this message translates to:
  /// **'Social Counseling'**
  String get moreSocialCounseling;

  /// No description provided for @moreDanceClub.
  ///
  /// In en, this message translates to:
  /// **'Dance Club'**
  String get moreDanceClub;

  /// No description provided for @moreSectionUsefulLinks.
  ///
  /// In en, this message translates to:
  /// **'Useful Links'**
  String get moreSectionUsefulLinks;

  /// No description provided for @moreUniversitySports.
  ///
  /// In en, this message translates to:
  /// **'University Sports'**
  String get moreUniversitySports;

  /// No description provided for @moreAntiDiscrimination.
  ///
  /// In en, this message translates to:
  /// **'What to do about discrimination?'**
  String get moreAntiDiscrimination;

  /// No description provided for @moreSectionHealthPartner.
  ///
  /// In en, this message translates to:
  /// **'Health Partner - Techniker Krankenkasse'**
  String get moreSectionHealthPartner;

  /// No description provided for @moreHealthAdvisor.
  ///
  /// In en, this message translates to:
  /// **'Marc Rohde (University Advisor)'**
  String get moreHealthAdvisor;

  /// No description provided for @moreTkAppointmentService.
  ///
  /// In en, this message translates to:
  /// **'TK Appointment Service'**
  String get moreTkAppointmentService;

  /// No description provided for @moreSectionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get moreSectionOther;

  /// No description provided for @morePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get morePrivacyPolicy;

  /// No description provided for @moreImprint.
  ///
  /// In en, this message translates to:
  /// **'Imprint'**
  String get moreImprint;

  /// No description provided for @moreUsedResources.
  ///
  /// In en, this message translates to:
  /// **'Used Resources'**
  String get moreUsedResources;

  /// No description provided for @moreFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get moreFeedback;

  /// No description provided for @navSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Set the order of the tabs and mark which page should be shown first when the app starts.'**
  String get navSettingsDescription;

  /// No description provided for @navSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'The dot marks the start page. Press and hold the handle on the right to change the order.'**
  String get navSettingsHint;

  /// No description provided for @walletTicketUpdated.
  ///
  /// In en, this message translates to:
  /// **'Ticket updated!'**
  String get walletTicketUpdated;

  /// No description provided for @walletTicketExpiredWarning.
  ///
  /// In en, this message translates to:
  /// **'Ticket may have expired!'**
  String get walletTicketExpiredWarning;

  /// No description provided for @walletReenterLogin.
  ///
  /// In en, this message translates to:
  /// **'Please re-enter your login credentials.'**
  String get walletReenterLogin;

  /// No description provided for @walletMensaBalance.
  ///
  /// In en, this message translates to:
  /// **'Mensa Balance'**
  String get walletMensaBalance;

  /// No description provided for @walletCampusAbc.
  ///
  /// In en, this message translates to:
  /// **'Campus ABC'**
  String get walletCampusAbc;

  /// No description provided for @walletFutureFeaturesInfo.
  ///
  /// In en, this message translates to:
  /// **'This section will be continuously expanded in future versions to integrate useful tools into the app.'**
  String get walletFutureFeaturesInfo;

  /// No description provided for @walletTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Deutschlandsemesterticket'**
  String get walletTicketTitle;

  /// No description provided for @walletTicketBirthdate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth: {date}'**
  String walletTicketBirthdate(String date);

  /// No description provided for @walletTicketValidFrom.
  ///
  /// In en, this message translates to:
  /// **'From: {date}'**
  String walletTicketValidFrom(String date);

  /// No description provided for @walletTicketValidTill.
  ///
  /// In en, this message translates to:
  /// **'To: {date}'**
  String walletTicketValidTill(String date);

  /// No description provided for @walletTicketValidityRegion.
  ///
  /// In en, this message translates to:
  /// **'Validity area: {region}'**
  String walletTicketValidityRegion(String region);

  /// No description provided for @walletTicketIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued: {date}'**
  String walletTicketIssued(String date);

  /// No description provided for @walletAddSemesterTicket.
  ///
  /// In en, this message translates to:
  /// **'Add your semester ticket'**
  String get walletAddSemesterTicket;

  /// No description provided for @walletLeitwarteTitle.
  ///
  /// In en, this message translates to:
  /// **'RUB Emergency Control Center'**
  String get walletLeitwarteTitle;

  /// No description provided for @walletLeitwarteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Staffed 24/7 for any emergencies'**
  String get walletLeitwarteSubtitle;

  /// No description provided for @mensaBalanceCardDetected.
  ///
  /// In en, this message translates to:
  /// **'Mensa card detected!'**
  String get mensaBalanceCardDetected;

  /// No description provided for @mensaBalanceReadError.
  ///
  /// In en, this message translates to:
  /// **'Error reading card!'**
  String get mensaBalanceReadError;

  /// No description provided for @mensaBalanceMultipleTags.
  ///
  /// In en, this message translates to:
  /// **'Multiple NFC tags found! Please try again.'**
  String get mensaBalanceMultipleTags;

  /// No description provided for @mensaBalanceScanPrompt.
  ///
  /// In en, this message translates to:
  /// **'Scan your card.'**
  String get mensaBalanceScanPrompt;

  /// No description provided for @mensaBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance: '**
  String get mensaBalanceLabel;

  /// No description provided for @mensaBalanceLastTransaction.
  ///
  /// In en, this message translates to:
  /// **'Last transaction: -{amount} €'**
  String mensaBalanceLastTransaction(String amount);

  /// No description provided for @mensaBalanceScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan card'**
  String get mensaBalanceScanTitle;

  /// No description provided for @mensaBalanceScanDescription.
  ///
  /// In en, this message translates to:
  /// **'Hold your student ID against your smartphone to scan it.'**
  String get mensaBalanceScanDescription;

  /// No description provided for @mensaBalanceNfcDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC disabled'**
  String get mensaBalanceNfcDisabledTitle;

  /// No description provided for @mensaBalanceNfcDisabledDescription.
  ///
  /// In en, this message translates to:
  /// **'NFC must be enabled to read your AKAFÖ balance.'**
  String get mensaBalanceNfcDisabledDescription;

  /// No description provided for @mensaBalanceLastBalance.
  ///
  /// In en, this message translates to:
  /// **'Last balance: {amount} €'**
  String mensaBalanceLastBalance(String amount);

  /// No description provided for @mensaBalanceLastScannedTransaction.
  ///
  /// In en, this message translates to:
  /// **'Last scanned transaction: -{amount} €'**
  String mensaBalanceLastScannedTransaction(String amount);

  /// No description provided for @ticketLoginRubId.
  ///
  /// In en, this message translates to:
  /// **'RUB LoginID'**
  String get ticketLoginRubId;

  /// No description provided for @ticketLoginRubPassword.
  ///
  /// In en, this message translates to:
  /// **'RUB Password'**
  String get ticketLoginRubPassword;

  /// No description provided for @ticketLoginFillBothFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in both fields!'**
  String get ticketLoginFillBothFields;

  /// No description provided for @ticketLoginCheckInternet.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection!'**
  String get ticketLoginCheckInternet;

  /// No description provided for @ticketLoginInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect LoginID and/or password!'**
  String get ticketLoginInvalidCredentials;

  /// No description provided for @ticketLoginLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading the ticket!'**
  String get ticketLoginLoadError;

  /// No description provided for @ticketLoginDataPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your credentials are stored encrypted on your device and are only sent to the RUB when logging in.'**
  String get ticketLoginDataPrivacyNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
