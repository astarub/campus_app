import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_onboarding/flutter_onboarding.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:campus_app/core/settings.dart';
import 'package:campus_app/core/themes.dart';
import 'package:campus_app/core/injection.dart';
import 'package:campus_app/core/backend/backend_repository.dart';
import 'package:campus_app/core/backend/entities/study_course_entity.dart';
import 'package:campus_app/pages/home/home_page.dart';
import 'package:campus_app/pages/home/widgets/animated_onboarding_entry.dart';
import 'package:campus_app/pages/home/widgets/study_selection.dart';
import 'package:campus_app/pages/home/widgets/theme_selection.dart';
import 'package:campus_app/utils/pages/main_utils.dart';
import 'package:campus_app/utils/widgets/campus_button.dart';
import 'package:campus_app/utils/widgets/campus_text_button.dart';
import 'package:campus_app/utils/widgets/campus_icon_button.dart';
import 'package:campus_app/utils/widgets/campus_segmented_triple_control.dart';

import 'package:campus_app/l10n/l10n.dart';

class OnboardingPage extends StatefulWidget {
  final GlobalKey<HomePageState> homePageKey;

  final GlobalKey<NavigatorState> mainNavigatorKey;

  const OnboardingPage({
    super.key,
    required this.homePageKey,
    required this.mainNavigatorKey,
  });

  @override
  State<OnboardingPage> createState() => OnboardingPageState();
}

class OnboardingPageState extends State<OnboardingPage> {
  final GlobalKey<HomePageState> homeKey = GlobalKey();
  final GlobalKey<OnboardingSliderState> onboardingSliderKey = GlobalKey();
  final GlobalKey<ThemeSelectionState> themeSelectionKey = GlobalKey();

  final BackendRepository backendRepository = sl<BackendRepository>();
  final MainUtils mainUtils = sl<MainUtils>();

  // Selected options during onboarding
  List<StudyCourse> selectedStudies = [];

  String selLanguageCode = 'de';

  bool firebaseAccepted = true;
  int selectedTheme = 0;

  final SystemUiOverlayStyle lightSystemUiStyle = const SystemUiOverlayStyle(
    statusBarBrightness: Brightness.light, // iOS
    statusBarColor: Colors.white, // Android
    statusBarIconBrightness: Brightness.dark, // Android
    systemNavigationBarColor: Colors.white, // Android
    systemNavigationBarIconBrightness: Brightness.dark, // Android
  );
  final SystemUiOverlayStyle darkSystemUiStyle = const SystemUiOverlayStyle(
    statusBarBrightness: Brightness.dark, // iOS
    statusBarColor: Color.fromRGBO(14, 20, 32, 1), // Android
    statusBarIconBrightness: Brightness.light, // Android
    systemNavigationBarColor: Color.fromRGBO(17, 25, 38, 1), // Android
    systemNavigationBarIconBrightness: Brightness.light, // Android
  );
  final SystemUiOverlayStyle lightTabletSystemUiStyle = const SystemUiOverlayStyle(
    statusBarBrightness: Brightness.light, // iOS
    statusBarColor: Color.fromRGBO(245, 246, 250, 1), // Android
    statusBarIconBrightness: Brightness.dark, // Android
    systemNavigationBarColor: Color.fromRGBO(245, 246, 250, 1), // Android
    systemNavigationBarIconBrightness: Brightness.dark, // Android
  );
  final SystemUiOverlayStyle darkTabletSystemUiStyle = const SystemUiOverlayStyle(
    statusBarBrightness: Brightness.dark, // iOS
    statusBarColor: Color.fromRGBO(17, 25, 38, 1), // Android
    statusBarIconBrightness: Brightness.light, // Android
    systemNavigationBarColor: Color.fromRGBO(17, 25, 38, 1), // Android
    systemNavigationBarIconBrightness: Brightness.light, // Android
  );

  void saveSelections() {
    final Settings newSettings = Provider.of<SettingsHandler>(context, listen: false).currentSettings.copyWith(
          useSystemDarkmode: selectedTheme == 0,
          useDarkmode: selectedTheme == 2,
          selectedStudyCourses: selectedStudies,
          studyCoursePopup: true,
          useFirebase: firebaseAccepted ? FirebaseStatus.permitted : FirebaseStatus.forbidden,
        );

    if (firebaseAccepted) mainUtils.initializeFirebase(widget.homePageKey.currentContext!);

    debugPrint('Onboarding completed. Selected study-courses: ${newSettings.selectedStudyCourses.map((c) => c.name)}');

    Provider.of<SettingsHandler>(context, listen: false).currentSettings = newSettings;

    mainUtils.setIntialStudyCoursePublishers(Provider.of<SettingsHandler>(context, listen: false), selectedStudies);
  }

  void openLink(BuildContext context, String url) {
    debugPrint('Opening external ressource: $url');

    // Open in external browser
    launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  }

  void changeTheme(int selectedThemeMode) {
    selectedTheme = selectedThemeMode;
    themeSelectionKey.currentState?.changeTheme(selectedThemeMode);
  }

  @override
  void initState() {
    super.initState();
    selLanguageCode = Provider.of<SettingsHandler>(
      context,
      listen: false,
    ).currentSettings.languageCode;
    backendRepository.loadStudyCourses(
      Provider.of<SettingsHandler>(context, listen: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: MediaQuery.of(context).size.shortestSide < 600
          ? Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
              ? lightSystemUiStyle
              : darkSystemUiStyle
          : Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
              ? lightTabletSystemUiStyle
              : darkTabletSystemUiStyle,
      child: Scaffold(
        backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
        body: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.shortestSide >= 600 ? 550 : null,
            child: OnboardingSlider(
              key: onboardingSliderKey,
              donePage: HomePage(key: homeKey, mainNavigatorKey: widget.mainNavigatorKey),
              onDone: saveSelections,
              doneButtonText: l10n.onboardingDone,
              buttonTextStyle: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelMedium,
              backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
              buttonColor: Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                  ? Colors.black
                  : const Color.fromRGBO(34, 40, 54, 1),
              pageIndicatorColor: Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                  ? Colors.black
                  : const Color.fromRGBO(184, 186, 191, 1),
              inactivePageIndicatorColor:
                  Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                      ? const Color.fromARGB(255, 228, 228, 228)
                      : const Color.fromRGBO(34, 40, 54, 1),
              nextButtonIcon: SvgPicture.asset(
                'assets/img/icons/arrow-right.svg',
                colorFilter: ColorFilter.mode(
                  Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                      ? Colors.white
                      : const Color.fromRGBO(184, 186, 191, 1),
                  BlendMode.srcIn,
                ),
              ),
              items: [
                // choose initial language
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.onboardingLanguageTitle,
                          style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),
                        DropdownButtonFormField<String>(
                          value: selLanguageCode,
                          decoration: InputDecoration(
                            labelText: l10n.onboardingAppLanguage,
                            border: const OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'de',
                              child: Text('Deutsch'),
                            ),
                            DropdownMenuItem(
                              value: 'en',
                              child: Text('English'),
                            ),
                            DropdownMenuItem(
                              value: 'ar',
                              child: Text('العربية'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            final settingsHandler = Provider.of<SettingsHandler>(
                              context,
                              listen: false,
                            );
                            settingsHandler.currentSettings = settingsHandler.currentSettings.copyWith(
                              languageCode: value,
                            );
                            setState(() {
                              selLanguageCode = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // Welcome screen with logo
                SafeArea(
                  child: Column(
                    children: [
                      AnimatedOnboardingLogo(
                        offsetDuration: const Duration(milliseconds: 600),
                        logo: Container(
                          height: 300,
                          width: 300,
                          margin: const EdgeInsets.only(top: 80, bottom: 50),
                          child: Image.asset('assets/img/SplashScreen-logo.png', height: 300),
                        ),
                      ),
                      AnimatedOnboardingEntry(
                        offsetDuration: const Duration(milliseconds: 2000),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            'Campus App',
                            style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                          ),
                        ),
                      ),
                      AnimatedOnboardingEntry(
                        offsetDuration: const Duration(milliseconds: 2000),
                        interval: const Interval(0.08, 1, curve: Curves.easeOutCubic),
                        child: Text(
                          l10n.onboardingPresentedByAsta,
                          style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelSmall,
                        ),
                      ),
                    ],
                  ),
                ),
                // Choose study area
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30, bottom: 100),
                    child: Column(
                      children: [
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50, bottom: 10),
                            child: Text(
                              l10n.onboardingStudyCourseTitle,
                              style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                            ),
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.08, 1, curve: Curves.easeOutCubic),
                          child: Text(
                            l10n.onboardingStudyCourseDescription,
                            style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (Provider.of<SettingsHandler>(context, listen: false)
                            .currentSettings
                            .studyCourses
                            .isNotEmpty) ...[
                          Expanded(
                            child: AnimatedOnboardingEntry(
                              offsetDuration: const Duration(milliseconds: 500),
                              interval: const Interval(0.16, 1, curve: Curves.easeOutCubic),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 50),
                                child: StudySelection(
                                  availableStudies:
                                      Provider.of<SettingsHandler>(context, listen: false).currentSettings.studyCourses,
                                  selectedStudies: selectedStudies,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          Padding(
                            padding: const EdgeInsets.only(top: 50),
                            child: SizedBox(
                              height: 35,
                              child: CircularProgressIndicator(
                                backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.cardColor,
                                color: Provider.of<ThemesNotifier>(context).currentThemeData.primaryColor,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                // Accept or decline use of Firebase
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30, bottom: 100),
                    child: Column(
                      children: [
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50, bottom: 10),
                            child: Text(
                              l10n.onboardingPrivacyTitle,
                              style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                            ),
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.08, 1, curve: Curves.easeOutCubic),
                          child: Text(
                            l10n.onboardingFirebaseDescription,
                            style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.16, 1, curve: Curves.easeOutCubic),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 15),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                l10n.onboardingEnablePushNotifications,
                                style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.headlineSmall,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: AnimatedOnboardingEntry(
                            offsetDuration: const Duration(milliseconds: 500),
                            interval: const Interval(0.24, 1, curve: Curves.easeOutCubic),
                            child: SingleChildScrollView(
                              child: Text(
                                l10n.onboardingPrivacyText,
                                style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                                textAlign: TextAlign.justify,
                              ),
                            ),
                          ),
                        ),
                        // No button
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.32, 1, curve: Curves.easeOutCubic),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 16),
                            child: CampusTextButton(
                              buttonText: l10n.onboardingDecline,
                              onTap: () {
                                firebaseAccepted = false;
                                onboardingSliderKey.currentState?.nextPage();
                              },
                            ),
                          ),
                        ),
                        // Yes button
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.40, 1, curve: Curves.easeOutCubic),
                          child: CampusButton(
                            text: l10n.onboardingAccept,
                            onTap: () {
                              firebaseAccepted = true;
                              onboardingSliderKey.currentState?.nextPage();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Choose theme
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30, bottom: 100),
                    child: Column(
                      children: [
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 100, bottom: 80),
                            child: ThemeSelection(key: themeSelectionKey),
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          //a
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.08, 1, curve: Curves.easeOutCubic),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              l10n.onboardingThemeTitle,
                              style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                            ),
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.16, 1, curve: Curves.easeOutCubic),
                          child: Text(
                            l10n.onboardingThemeDescription,
                            style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        // Toggle
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.24, 1, curve: Curves.easeOutCubic),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 80),
                            child: CampusSegmentedTripleControl(
                              leftTitle: l10n.onboardingThemeSystem,
                              centerTitle: l10n.onboardingThemeLight,
                              rightTitle: l10n.onboardingThemeDark,
                              onChanged: changeTheme,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Feedback
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30, bottom: 100),
                    child: Column(
                      children: [
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50, bottom: 10),
                            child: Text(
                              l10n.onboardingFeedbackTitle,
                              style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                            ),
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.08, 1, curve: Curves.easeOutCubic),
                          child: Text(
                            l10n.onboardingFeedbackDescription,
                            style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        AnimatedOnboardingEntry(
                          offsetDuration: const Duration(milliseconds: 500),
                          interval: const Interval(0.16, 1, curve: Curves.easeOutCubic),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CampusIconButton(
                                  iconPath: 'assets/img/icons/github.svg',
                                  onTap: () => openLink(context, 'https://github.com/astarub/campus_app/discussions'),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 30),
                                  child: CampusIconButton(
                                    iconPath: 'assets/img/icons/discord-filled.svg',
                                    onTap: () => openLink(context, 'https://discord.gg/BYdg3pXjab'),
                                  ),
                                ),
                                CampusIconButton(
                                  iconPath: 'assets/img/icons/mail.svg',
                                  onTap: () => openLink(context, 'mailto:dev@asta-bochum.de'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: AnimatedOnboardingEntry(
                              offsetDuration: const Duration(milliseconds: 500),
                              interval: const Interval(0.24, 1, curve: Curves.easeOutCubic),
                              child: SizedBox(
                                height: 80,
                                child: Image.asset(
                                  'assets/img/SplashScreen-AStA-branding.png',
                                  color:
                                      Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.dark
                                          ? const Color.fromRGBO(37, 49, 71, 1)
                                          : null,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
