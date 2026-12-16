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
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsSectionTheming => 'المظهر';

  @override
  String get settingsSystemDarkmode => 'الوضع الداكن للنظام';

  @override
  String get settingsDarkmode => 'الوضع الداكن';

  @override
  String get settingsSectionGeneral => 'البيانات الشخصية';

  @override
  String get settingsStudyCourse => 'التخصص الدراسي';

  @override
  String get settingsChange => 'تغيير';

  @override
  String get settingsSectionBehavior => 'السلوك';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageDialogTitle => 'اختر اللغة';

  @override
  String get settingsStartPageNavbar => 'الصفحة الرئيسية وشريط التنقل';

  @override
  String get settingsExternalBrowser => 'استخدام متصفح خارجي للروابط';

  @override
  String get settingsSystemTextScaling => 'استخدام حجم الخط الخاص بالنظام';

  @override
  String get settingsFullscreenTicket => 'عرض رمز التذكرة الجامعية بملء الشاشة';

  @override
  String get settingsSectionPrivacy => 'الخصوصية';

  @override
  String get settingsGoogleServices => 'خدمات Google للإشعارات';

  @override
  String get settingsSectionPushNotifications => 'الإشعارات الفورية';

  @override
  String get settingsSavedEventsNotifications => 'إشعارات الفعاليات المحفوظة';

  @override
  String get settingsSectionEmailClient => 'البريد الإلكتروني';

  @override
  String get settingsEmailSetupHint =>
      'قم بإعداد البريد الإلكتروني لتتمكن من تغيير هذه الإعدادات.';

  @override
  String get settingsDisplayName => 'اسم العرض';

  @override
  String get settingsChangeDisplayName => 'تغيير اسم العرض';

  @override
  String get settingsSaveFailed => 'فشل الحفظ!';

  @override
  String get settingsEmailNotifications => 'إشعارات البريد الإلكتروني';

  @override
  String get settingsEmailNotificationDetails =>
      'عرض المرسل والموضوع في الإشعارات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get navFeed => 'آخر الأخبار';

  @override
  String get navEvents => 'الفعاليات';

  @override
  String get navCoupons => 'القسائم';

  @override
  String get navNavigation => 'التنقل';

  @override
  String get navMensa => 'المطعم الجامعي';

  @override
  String get navWallet => 'المحفظة';

  @override
  String get navEmail => 'البريد الإلكتروني';

  @override
  String get navMore => 'المزيد';

  @override
  String get onboardingDone => 'إنهاء';

  @override
  String get onboardingLanguageTitle => 'اختر اللغة';

  @override
  String get onboardingAppLanguage => 'لغة التطبيق';

  @override
  String get onboardingPresentedByAsta => 'بالتقديم من مجلس الطلبة AStA';

  @override
  String get onboardingStudyCourseTitle => 'التخصص الدراسي';

  @override
  String get onboardingStudyCourseDescription =>
      'اختر تخصصك الدراسي الحالي لعرض الفعاليات والأخبار المناسبة لك.';

  @override
  String get onboardingPrivacyTitle => 'الخصوصية';

  @override
  String get onboardingEnablePushNotifications => 'تفعيل الإشعارات الفورية';

  @override
  String get onboardingDecline => 'لا، شكرًا.';

  @override
  String get onboardingAccept => 'نعم، لا مشكلة';

  @override
  String get onboardingThemeTitle => 'المظهر';

  @override
  String get onboardingThemeDescription =>
      'تباين عالٍ أو مظهر بسيط. نهار أم ليل.\nاختر تصميمك.';

  @override
  String get onboardingThemeSystem => 'النظام';

  @override
  String get onboardingThemeLight => 'فاتح';

  @override
  String get onboardingThemeDark => 'داكن';

  @override
  String get onboardingFeedbackTitle => 'الملاحظات';

  @override
  String get onboardingFirebaseDescription =>
      'نستخدم حاليًا Firebase، وهي خدمة من Google، لإرسال إشعارات حول الفعاليات والمواعيد المفاجئة في الجامعة.\nإذا لم ترغب في ذلك، فنحن نحترم اختيارك.\nسنقدم بديلًا لا يعتمد على Google في وقت لاحق من هذا العام.';

  @override
  String get onboardingPrivacyText =>
      'لتلقي الإشعارات الفورية من تطبيق Campus، أوافق على نقل البيانات الشخصية (عنوان IP والمواضيع المشترَك بها) إلى خوادم شركة Google في الولايات المتحدة الأمريكية. أعلم أن مستوى حماية البيانات هناك قد لا يكون مناسبًا، وأن السلطات الأمريكية قد تتمكن من الوصول إلى هذه البيانات دون إبلاغي بذلك.\nيمكن العثور على مزيد من المعلومات في سياسة الخصوصية.\nيمكن سحب هذه الموافقة في أي وقت من خلال «الإعدادات».';

  @override
  String get onboardingFeedbackDescription =>
      'هل لديك فكرة لتحسين التطبيق؟\nهل تفتقد ميزة معينة؟ تواصل معنا!\n\nساهم في تطوير تطبيق Campus من خلال الملاحظات أو الاقتراحات أو المشاركة الفعلية في التطوير.\n\nيمكنك التواصل معنا عبر القنوات التالية:';

  @override
  String get moreTitle => 'الإعدادات والمزيد';

  @override
  String get moreBikeWorkshop => 'ورشة إصلاح الدراجات';

  @override
  String get moreSocialCounseling => 'الاستشارات الاجتماعية';

  @override
  String get moreDanceClub => 'نادي الرقص';

  @override
  String get moreSectionUsefulLinks => 'روابط مفيدة';

  @override
  String get moreUniversitySports => 'الرياضة الجامعية';

  @override
  String get moreAntiDiscrimination => 'ماذا تفعل في حالة التمييز؟';

  @override
  String get moreSectionHealthPartner => 'شريك الصحة - Techniker Krankenkasse';

  @override
  String get moreHealthAdvisor => 'Marc Rohde (مستشار جامعي)';

  @override
  String get moreTkAppointmentService => 'خدمة مواعيد TK';

  @override
  String get moreSectionOther => 'أخرى';

  @override
  String get morePrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get moreImprint => 'بيانات النشر';

  @override
  String get moreUsedResources => 'المصادر المستخدمة';

  @override
  String get moreFeedback => 'ملاحظات';

  @override
  String get navSettingsDescription =>
      'حدد ترتيب علامات التبويب واختر الصفحة التي تريد عرضها أولًا عند بدء التطبيق.';

  @override
  String get navSettingsHint =>
      'تشير النقطة إلى الصفحة الرئيسية. اضغط مطولًا على المقبض الموجود على اليمين لتغيير الترتيب.';

  @override
  String get walletTicketUpdated => 'تم تحديث التذكرة!';

  @override
  String get walletTicketExpiredWarning => 'قد تكون التذكرة منتهية الصلاحية!';

  @override
  String get walletReenterLogin => 'يرجى إدخال بيانات تسجيل الدخول مرة أخرى.';

  @override
  String get walletMensaBalance => 'رصيد المطعم الجامعي';

  @override
  String get walletCampusAbc => 'Campus ABC';

  @override
  String get walletFutureFeaturesInfo =>
      'ستتم إضافة المزيد من الميزات إلى هذا القسم في الإصدارات القادمة لتوفير أدوات مفيدة داخل التطبيق.';

  @override
  String get walletTicketTitle => 'تذكرة الفصل الدراسي Deutschlandticket';

  @override
  String walletTicketBirthdate(String date) {
    return 'تاريخ الميلاد: $date';
  }

  @override
  String walletTicketValidFrom(String date) {
    return 'صالحة من: $date';
  }

  @override
  String walletTicketValidTill(String date) {
    return 'صالحة حتى: $date';
  }

  @override
  String walletTicketValidityRegion(String region) {
    return 'منطقة الصلاحية: $region';
  }

  @override
  String walletTicketIssued(String date) {
    return 'تاريخ الإصدار: $date';
  }

  @override
  String get walletAddSemesterTicket => 'أضف تذكرة الفصل الدراسي الخاصة بك';

  @override
  String get walletLeitwarteTitle => 'مركز الطوارئ في RUB';

  @override
  String get walletLeitwarteSubtitle =>
      'يعمل على مدار الساعة طوال أيام الأسبوع لحالات الطوارئ';

  @override
  String get mensaBalanceCardDetected => 'تم اكتشاف بطاقة المطعم الجامعي!';

  @override
  String get mensaBalanceReadError => 'حدث خطأ أثناء قراءة البطاقة!';

  @override
  String get mensaBalanceMultipleTags =>
      'تم العثور على عدة علامات NFC! حاول مرة أخرى.';

  @override
  String get mensaBalanceScanPrompt => 'امسح بطاقتك.';

  @override
  String get mensaBalanceLabel => 'الرصيد: ';

  @override
  String mensaBalanceLastTransaction(String amount) {
    return 'آخر عملية خصم: -$amount €';
  }

  @override
  String get mensaBalanceScanTitle => 'مسح البطاقة';

  @override
  String get mensaBalanceScanDescription =>
      'قرّب بطاقتك الجامعية من هاتفك لمسحها.';

  @override
  String get mensaBalanceNfcDisabledTitle => 'تقنية NFC غير مفعّلة';

  @override
  String get mensaBalanceNfcDisabledDescription =>
      'يجب تفعيل NFC لقراءة رصيد AKAFÖ الخاص بك.';

  @override
  String mensaBalanceLastBalance(String amount) {
    return 'آخر رصيد: $amount €';
  }

  @override
  String mensaBalanceLastScannedTransaction(String amount) {
    return 'آخر عملية خصم ممسوحة: -$amount €';
  }

  @override
  String get ticketLoginRubId => 'معرّف تسجيل الدخول RUB';

  @override
  String get ticketLoginRubPassword => 'كلمة مرور RUB';

  @override
  String get ticketLoginFillBothFields => 'يرجى ملء كلا الحقلين!';

  @override
  String get ticketLoginCheckInternet => 'يرجى التحقق من اتصالك بالإنترنت!';

  @override
  String get ticketLoginInvalidCredentials =>
      'معرّف تسجيل الدخول أو كلمة المرور غير صحيحة!';

  @override
  String get ticketLoginLoadError => 'حدث خطأ أثناء تحميل التذكرة!';

  @override
  String get ticketLoginDataPrivacyNote =>
      'يتم تخزين بيانات تسجيل الدخول الخاصة بك بشكل مشفر على جهازك، ولا يتم إرسالها إلى RUB إلا عند تسجيل الدخول.';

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
